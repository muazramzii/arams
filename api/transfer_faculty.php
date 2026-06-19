<?php
// ============================================================
//  ARAMS — Transfer Lecturer Faculty (Admin)
//  Updates the lecturer's CURRENT faculty, logs the transfer in
//  tbl_faculty_transfer, and LEAVES existing records' faculty_id
//  snapshot intact so past output stays credited to the faculty
//  that produced it (historical accuracy).
// ============================================================
require_once __DIR__ . '/../config/database.php';
require_once __DIR__ . '/../includes/auth.php';
requireRole('Admin');
header('Content-Type: application/json');

$body       = json_decode(file_get_contents('php://input'), true) ?? [];
$lecturerId = (int)($body['lecturer_id']   ?? 0);
$toFaculty  = (int)($body['to_faculty_id'] ?? 0);
$remarks    = trim((string)($body['remarks'] ?? ''));

if (!$lecturerId || !$toFaculty) jsonResponse(false, 'Missing lecturer or destination faculty.');

$db      = getDB();
$adminId = $_SESSION['user_id'] ?? null;

// Current (from) faculty
$stmt = $db->prepare("SELECT faculty_id FROM tbl_lecturer WHERE lecturer_id = ?");
$stmt->execute([$lecturerId]);
$fromFaculty = $stmt->fetchColumn();
if ($fromFaculty === false) jsonResponse(false, 'Lecturer not found.');
$fromFaculty = (int)$fromFaculty;

if ($fromFaculty === $toFaculty) jsonResponse(false, 'Lecturer is already in that faculty.');

$db->beginTransaction();
try {
    // 1. Move the lecturer to the new faculty (current state only)
    $db->prepare("UPDATE tbl_lecturer SET faculty_id = ? WHERE lecturer_id = ?")
       ->execute([$toFaculty, $lecturerId]);

    // 2. Record the transfer in history.
    //    NOTE: existing tbl_research_data.faculty_id snapshots are intentionally
    //    left unchanged — past records remain credited to their original faculty.
    $db->prepare(
        "INSERT INTO tbl_faculty_transfer
            (lecturer_id, from_faculty_id, to_faculty_id, transferred_by, remarks)
         VALUES (?, ?, ?, ?, ?)"
    )->execute([$lecturerId, $fromFaculty, $toFaculty, $adminId, ($remarks !== '' ? $remarks : null)]);

    $db->commit();
} catch (Throwable $e) {
    $db->rollBack();
    jsonResponse(false, 'Transfer failed: ' . $e->getMessage());
}

// 3. Audit log (best-effort, never blocks the response)
try {
    $db->prepare(
        "INSERT INTO tbl_audit_log (user_id, action, target_id, target_type, details)
         VALUES (?, ?, ?, ?, ?)"
    )->execute([
        $adminId,
        'Transferred Faculty',
        $lecturerId,
        'Lecturer',
        "from_faculty_id=$fromFaculty; to_faculty_id=$toFaculty; remarks=" . ($remarks !== '' ? $remarks : '-')
    ]);
} catch (Throwable $e) { /* ignore */ }

jsonResponse(true, 'Faculty transferred. Past records remain credited to the original faculty.');