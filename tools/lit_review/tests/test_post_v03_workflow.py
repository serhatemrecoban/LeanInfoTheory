"""Post-v0.3 admission and delivery on temporary repositories with synthetic actors."""
import hashlib
import json
from pathlib import Path
import re
import unittest

import test_project_workflow as helpers
import test_release3_workflow as historical


POST_V03_MAP = "docs/plans/post-v0.3-chunk-map.md"
MAPS = (historical.LEGACY_MAP, historical.RELEASE3_MAP, POST_V03_MAP)


class PostV03WorkflowTests(unittest.TestCase):
    def source_copy(self, chunk):
        fixture = historical.Release3WorkflowTests(methodName="runTest")
        fixture.setUp()
        self.addCleanup(fixture.doCleanups)
        fixture.select_chunk(chunk)
        f = fixture.f
        f.put(helpers.project.PARALLEL_OPERATIONS, "# Parallel chunk operations fixture\n")
        f.put(POST_V03_MAP, "# Programme after v0.3.0\nProgrammatic guidance for fixture chunks.\n")
        return f

    def check_delivery(self, f, request, kind, programme, file_delivery):
        """Read the delivered bytes, then submit a synthetic transport observation and report."""
        ref = request["reference"]
        packet = f.w.verified_file_packet(ref) if file_delivery else None
        observation = f.empty_submission(request)
        arguments = observation["tool_call"]["arguments"]
        if packet:
            arguments["message"] = packet["message"]
            raw = Path(packet["path"]).read_bytes()
            self.assertEqual(packet["bytes"], len(raw))
            self.assertEqual(packet["sha256"], hashlib.sha256(raw).hexdigest())
            self.assertIn(packet["attestation"], arguments["message"])
        else:
            raw = arguments["message"].encode("utf-8")

        rendered_text = raw.decode("utf-8")
        self.assertEqual(rendered_text, request["text"])
        title, body = rendered_text.split("\n\n", 1)
        self.assertIn("SOURCE REVIEW", title)
        payload = json.loads(body)
        self.assertEqual(payload, request["payload"])
        self.assertEqual(payload["kind"], kind)
        self.assertEqual(payload["target_id"], f.w.plan_id if kind == "PLAN" else f.chunk + ".01")
        self.assertEqual(payload["binding"]["chunk"], f.chunk)
        self.assertEqual(payload["binding"]["reviewer"], f.reviewer)
        self.assertEqual(payload["requirements"], [f.criterion()])
        self.assertEqual([path for path in payload["context_documents"] if path in MAPS], [programme])
        self.assertEqual(helpers.project.PARALLEL_OPERATIONS in payload["context_documents"],
                         int(f.chunk[1:]) >= 42)
        if f.chunk != "C24":
            self.assertIn(f.plan_path, payload["context_documents"])
        if programme == POST_V03_MAP:
            self.assertTrue(any("chunk plan" in rule and "normative_excerpt" in rule
                                for rule in payload["review_rules"]))
            for count in ("601", "811", "918"):
                self.assertIn(count, payload["validation_guidance"]["growth_boundary"])
        manifest = f.w.store.get(payload["source_ref"], "manifest")
        for path in (programme, f.plan_path):
            contents = (f.root / path).read_bytes()
            self.assertEqual(bytes.fromhex(manifest["source_bytes"][path]), contents)
            self.assertEqual(payload["source_inventory"][path]["sha256"], hashlib.sha256(contents).hexdigest())

        observation["original_event"] = json.dumps({"task_name": f.reviewer})
        if kind == "PLAN":
            f.w.plan_review_record(ref, "INTENT", "Synthetic fixture PLAN delivery.", {})
            observation["submission_result"] = "ACKNOWLEDGED"
            f.w.plan_review_record(ref, "SUBMISSION", observation["original_event"], observation)
        else:
            f.w.dispatch_intent(ref)
            f.w.record_submission(ref, "ACKNOWLEDGED", observation)

        def receive(raw_report):
            report_observation = f.observation(request, raw_report)
            if kind == "PLAN":
                return f.w.plan_review_record(ref, "REPORT", raw_report, report_observation)
            return f.w.receive_report(raw_report, report_observation, payload["request_id"], payload["attempt"])

        report = json.loads(f.report(request, status="NOT_ESTABLISHED"))
        if packet:
            if kind == "PLAN":
                with self.assertRaisesRegex(helpers.Refusal, "REVIEW_FILE_NOT_ATTESTED"):
                    receive(json.dumps(report))
            report["report"]["scope"] += "\n" + packet["attestation"]
        received = receive(json.dumps(report))
        self.assertEqual(received["classification"], "VALID")
        if kind == "PLAN":
            self.assertFalse(f.w.plan_review_result()["plan_approved"])
            self.assertIsNone(f.state()["active"])
        self.assertFalse(f.state()["completed"])
        return {"request_ref": ref, "text": rendered_text, "packet": packet,
                "submission": observation, "synthetic_report": report, "received": received["classification"]}

    def exercise_routing(self, chunk, programme, file_delivery):
        f = self.source_copy(chunk)
        f.write_plan("Proposed")
        f.session("PLAN")
        plan = f.w.plan_review_request(f"lit-review:{chunk}:plan-fixture:routing", verified_file=file_delivery)
        plan_evidence = self.check_delivery(f, plan, "PLAN", programme, file_delivery)
        f.claim1 += " Preserve the separate approved fixture step."
        f.write_plan()
        f.open_bound_session("STEP")
        _, step = f.prepared("routing", verified_file=file_delivery)
        return [plan_evidence, self.check_delivery(f, step, "STEP", programme, file_delivery)]

    def test_context_and_bound_plan_in_both_deliveries_at_new_endpoints(self):
        for chunk in ("C41", "C42", "C53", "C69", "C70"):
            for file_delivery in (False, True):
                with self.subTest(chunk=chunk, file_delivery=file_delivery):
                    self.exercise_routing(chunk, POST_V03_MAP, file_delivery)

    def test_historical_routes_when_all_three_maps_are_present(self):
        for chunk, programme in (("C24", historical.LEGACY_MAP), ("C40", historical.RELEASE3_MAP)):
            with self.subTest(chunk=chunk):
                self.exercise_routing(chunk, programme, False)

    def test_programme_map_cannot_be_the_normative_plan(self):
        for chunk in ("C41", "C69", "C70"):
            f = self.source_copy(chunk)
            f.install_bind()
            for path in (MAPS if chunk == "C41" else (*MAPS, helpers.project.PARALLEL_OPERATIONS)):
                f.plan_path = path
                # The procedure is outside docs/plans; the maps pass that first guard.
                refusal = "PLAN_LOCATION" if path == helpers.project.PARALLEL_OPERATIONS else "CHUNK_SPECIFIC_PLAN_REQUIRED"
                f.write_plan()
                for kind, session in (("PLAN", "plan-fixture"), ("STEP", "execution")):
                    with self.subTest(chunk=chunk, path=path, kind=kind):
                        with self.assertRaisesRegex(helpers.Refusal, refusal):
                            f.open_bound_session(kind)
                        self.assertFalse((f.root / ".lit-review/chunks" / chunk / session).exists())

    def test_roadmap_ids_match_the_canonical_recorder_range(self):
        roadmap = (Path(__file__).resolve().parents[3] / POST_V03_MAP).read_text(encoding="utf-8")
        rows = re.findall(r"^\| (4\.[12S]\.\d+) \| (C\d+) \|", roadmap, re.MULTILINE)
        ids = {"1": [*range(42, 50), 60, 61, 62, 50, 51, 52, 70],
               "2": [*range(53, 60), *range(63, 69)], "S": [41, 69]}
        expected = {(f"4.{lane}.{i}", f"C{n}") for lane, ns in ids.items()
                    for i, n in enumerate(ns, 1)}
        self.assertCountEqual(rows, expected)
        for alias, canonical in rows:
            self.assertEqual(helpers.project.chunk_id(canonical), canonical)
            with self.assertRaises(helpers.Refusal):
                helpers.project.chunk_id(alias)

    def test_interleaved_pilots_keep_parent_pause_and_request_source_separate(self):
        a, b = self.source_copy("C42"), self.source_copy("C53")
        a.parent, b.parent = "synthetic-track-one", "synthetic-track-two"

        def actor(f):
            return helpers.parent_actor(f.parent)

        with actor(a):
            a.session()
            a.w.control("PAUSE", a.auth("PAUSE", a.w.plan_id))
            self.assertEqual(a.named_next("paused", "C42.01")["status"], "SKIPPED_PAUSED")
        with actor(b):
            b.session()
            with self.assertRaisesRegex(helpers.Refusal, "WRONG_ORIGINATING_PARENT"):
                helpers.project.load_session(a.root, a.chunk, "execution", test=True)
            self.assertEqual(b.named_next("start", "C53.01")["target"], "C53.01")
            _, request = b.prepared("pilot", start=False)
            original = b.w.store.get(request["reference"])
            before = b.state()
        with actor(a):
            a.w.control("RELEASE", a.auth("RELEASE", a.w.plan_id))
            self.assertEqual(a.named_next("fresh", "C42.01")["target"], "C42.01")
            a.put("Case.lean", "-- Changed only in the Track 1 fixture.\n")
        with actor(b):
            self.assertEqual(b.state(), before)
            self.assertEqual(b.w.store.get(request["reference"]), original)
            expected = request["payload"]["source_inventory"]["Case.lean"]["sha256"]
            self.assertEqual(expected, helpers.digest((b.root / "Case.lean").read_bytes()))
            self.assertNotEqual(expected, helpers.digest((a.root / "Case.lean").read_bytes()))

    def test_cross_track_named_target_is_rejected(self):
        f = self.source_copy("C42")
        f.session("STEP")
        with self.assertRaises(helpers.Refusal):
            f.named_next("other-track", "C53.01")
        self.assertIsNone(f.state()["active"])

    def test_wrong_predecessor_creates_no_active_step(self):
        f = self.source_copy("C41")
        f.session("STEP")
        with self.assertRaisesRegex(helpers.Refusal, "WRONG_NAMED_PREDECESSOR"):
            f.named_next("wrong-predecessor", "C41.02", "C40.01")
        self.assertFalse(f.state()["completed"])
        self.assertIsNone(f.state()["active"])

    def test_missing_parallel_procedure_refuses_pilot_render(self):
        f = self.source_copy("C53")
        (f.root / helpers.project.PARALLEL_OPERATIONS).unlink()
        f.session("PLAN")
        with self.assertRaisesRegex(helpers.Refusal, "REVIEW_CONTEXT_SOURCE_MISSING"):
            f.w.plan_review_request("lit-review:C53:plan-fixture:missing-procedure")

    def test_missing_post_v03_map_refuses_render(self):
        f = self.source_copy("C41")
        (f.root / POST_V03_MAP).unlink()
        f.session("PLAN")
        before = f.state()
        with self.assertRaisesRegex(helpers.Refusal, "REVIEW_CONTEXT_SOURCE_MISSING"):
            f.w.plan_review_request("lit-review:C41:plan-fixture:missing-context")
        self.assertEqual(f.state(), before)
