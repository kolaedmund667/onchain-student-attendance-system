;; Attendance Registry Contract
;; Stores daily attendance data per course with comprehensive tracking

;; Error codes
(define-constant ERR-NOT-AUTHORIZED (err u100))
(define-constant ERR-COURSE-EXISTS (err u101))
(define-constant ERR-COURSE-NOT-FOUND (err u102))
(define-constant ERR-ATTENDANCE-EXISTS (err u103))
(define-constant ERR-INVALID-DATE (err u104))
(define-constant ERR-INVALID-STATUS (err u105))
(define-constant ERR-STUDENT-NOT-FOUND (err u106))
(define-constant ERR-ALREADY-MARKED (err u107))

;; Data structures
(define-map courses
  { course-id: (string-ascii 50) }
  {
    course-name: (string-utf8 100),
    instructor: principal,
    created-at: uint,
    is-active: bool,
    total-sessions: uint
  }
)

(define-map attendance-records
  { 
    course-id: (string-ascii 50),
    student: principal,
    date: uint
  }
  {
    status: (string-ascii 10),
    marked-by: principal,
    marked-at: uint,
    notes: (optional (string-utf8 200))
  }
)

(define-map student-attendance-summary
  {
    course-id: (string-ascii 50),
    student: principal
  }
  {
    total-present: uint,
    total-absent: uint,
    total-late: uint,
    last-attendance-date: uint
  }
)

(define-map course-session-dates
  {
    course-id: (string-ascii 50),
    date: uint
  }
  {
    session-number: uint,
    total-students: uint,
    present-count: uint,
    absent-count: uint,
    late-count: uint
  }
)

;; Data variables
(define-data-var contract-owner principal tx-sender)
(define-data-var total-courses uint u0)

;; Authorization checks
(define-read-only (is-contract-owner)
  (is-eq tx-sender (var-get contract-owner))
)

(define-read-only (is-course-instructor (course-id (string-ascii 50)))
  (match (map-get? courses { course-id: course-id })
    course-data (is-eq tx-sender (get instructor course-data))
    false
  )
)

;; Course management functions
(define-public (create-course (course-id (string-ascii 50)) (course-name (string-utf8 100)))
  (let
    (
      (existing-course (map-get? courses { course-id: course-id }))
    )
    (asserts! (is-none existing-course) ERR-COURSE-EXISTS)
    (map-set courses
      { course-id: course-id }
      {
        course-name: course-name,
        instructor: tx-sender,
        created-at: stacks-block-height,
        is-active: true,
        total-sessions: u0
      }
    )
    (var-set total-courses (+ (var-get total-courses) u1))
    (ok true)
  )
)

(define-public (update-course-status (course-id (string-ascii 50)) (is-active bool))
  (let
    (
      (course-data (unwrap! (map-get? courses { course-id: course-id }) ERR-COURSE-NOT-FOUND))
    )
    (asserts! (is-course-instructor course-id) ERR-NOT-AUTHORIZED)
    (map-set courses
      { course-id: course-id }
      (merge course-data { is-active: is-active })
    )
    (ok true)
  )
)

;; Attendance marking functions
(define-public (mark-attendance 
    (course-id (string-ascii 50))
    (student principal)
    (date uint)
    (status (string-ascii 10))
    (notes (optional (string-utf8 200)))
  )
  (let
    (
      (course-data (unwrap! (map-get? courses { course-id: course-id }) ERR-COURSE-NOT-FOUND))
      (existing-record (map-get? attendance-records { course-id: course-id, student: student, date: date }))
      (summary (default-to 
        { total-present: u0, total-absent: u0, total-late: u0, last-attendance-date: u0 }
        (map-get? student-attendance-summary { course-id: course-id, student: student })
      ))
      (session-data (default-to
        { session-number: u0, total-students: u0, present-count: u0, absent-count: u0, late-count: u0 }
        (map-get? course-session-dates { course-id: course-id, date: date })
      ))
    )
    (asserts! (is-course-instructor course-id) ERR-NOT-AUTHORIZED)
    (asserts! (get is-active course-data) ERR-COURSE-NOT-FOUND)
    (asserts! (is-none existing-record) ERR-ALREADY-MARKED)
    (asserts! (> date u0) ERR-INVALID-DATE)
    (asserts! (or (is-eq status "present") (is-eq status "absent") (is-eq status "late")) ERR-INVALID-STATUS)
    
    ;; Record attendance
    (map-set attendance-records
      { course-id: course-id, student: student, date: date }
      {
        status: status,
        marked-by: tx-sender,
        marked-at: stacks-block-height,
        notes: notes
      }
    )
    
    ;; Update student summary
    (map-set student-attendance-summary
      { course-id: course-id, student: student }
      {
        total-present: (if (is-eq status "present") (+ (get total-present summary) u1) (get total-present summary)),
        total-absent: (if (is-eq status "absent") (+ (get total-absent summary) u1) (get total-absent summary)),
        total-late: (if (is-eq status "late") (+ (get total-late summary) u1) (get total-late summary)),
        last-attendance-date: date
      }
    )
    
    ;; Update session data
    (map-set course-session-dates
      { course-id: course-id, date: date }
      {
        session-number: (if (is-eq (get session-number session-data) u0) 
          (+ (get total-sessions course-data) u1) 
          (get session-number session-data)),
        total-students: (+ (get total-students session-data) u1),
        present-count: (if (is-eq status "present") (+ (get present-count session-data) u1) (get present-count session-data)),
        absent-count: (if (is-eq status "absent") (+ (get absent-count session-data) u1) (get absent-count session-data)),
        late-count: (if (is-eq status "late") (+ (get late-count session-data) u1) (get late-count session-data))
      }
    )
    
    ;; Update course total sessions if new date
    (if (is-eq (get session-number session-data) u0)
      (map-set courses
        { course-id: course-id }
        (merge course-data { total-sessions: (+ (get total-sessions course-data) u1) })
      )
      true
    )
    
    (ok true)
  )
)

;; Read-only functions for querying data
(define-read-only (get-course-info (course-id (string-ascii 50)))
  (map-get? courses { course-id: course-id })
)

(define-read-only (get-attendance-record (course-id (string-ascii 50)) (student principal) (date uint))
  (map-get? attendance-records { course-id: course-id, student: student, date: date })
)

(define-read-only (get-student-summary (course-id (string-ascii 50)) (student principal))
  (map-get? student-attendance-summary { course-id: course-id, student: student })
)

(define-read-only (get-session-stats (course-id (string-ascii 50)) (date uint))
  (map-get? course-session-dates { course-id: course-id, date: date })
)

(define-read-only (calculate-attendance-percentage (course-id (string-ascii 50)) (student principal))
  (match (map-get? student-attendance-summary { course-id: course-id, student: student })
    summary
      (let
        (
          (total-attended (+ (get total-present summary) (get total-late summary)))
          (total-sessions (+ total-attended (get total-absent summary)))
        )
        (if (> total-sessions u0)
          (ok (/ (* total-attended u100) total-sessions))
          (ok u0)
        )
      )
    (ok u0)
  )
)

(define-read-only (get-total-courses)
  (ok (var-get total-courses))
)

(define-read-only (get-contract-owner)
  (ok (var-get contract-owner))
)

;; Transfer ownership
(define-public (transfer-ownership (new-owner principal))
  (begin
    (asserts! (is-contract-owner) ERR-NOT-AUTHORIZED)
    (var-set contract-owner new-owner)
    (ok true)
  )
)

;; title: attendance-registry
;; version:
;; summary:
;; description:

;; traits
;;

;; token definitions
;;

;; constants
;;

;; data vars
;;

;; data maps
;;

;; public functions
;;

;; read only functions
;;

;; private functions
;;

