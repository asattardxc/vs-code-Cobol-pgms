       IDENTIFICATION DIVISION.
       PROGRAM-ID. ABDSUB.

       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT EMP-TABLE
           ASSIGN TO 'EMPTABLE'
           ORGANIZATION IS INDEXED
           ACCESS MODE IS RANDOM
           RECORD KEY IS TB-EMP-NO
           FILE STATUS IS WS-FS.

       DATA DIVISION.
       FILE SECTION.
       FD  EMP-TABLE.
       01  EMP-TABLE-REC.
           05 TB-EMP-NO           PIC X(5).
           05 TB-EMP-NAME         PIC X(30).
           05 TB-EMP-SALARY       PIC 9(7)V99.
           05 TB-EMP-DEPT         PIC X(20).

       WORKING-STORAGE SECTION.
       01  WS-FS                  PIC X(2).

       LINKAGE SECTION.
       01  LS-EMP-NO             PIC X(5).
       01  LS-EMP-NAME           PIC X(30).
       01  LS-EMP-SALARY         PIC 9(7)V99.
       01  LS-EMP-DEPT           PIC X(20).

       PROCEDURE DIVISION USING LS-EMP-NO,
                              LS-EMP-NAME,
                              LS-EMP-SALARY,
                              LS-EMP-DEPT.

      *> cobol-lint CL002 001-main-para
       001-MAIN-PARA.
           PERFORM OPEN-FILE
           PERFORM READ-RECORD
           PERFORM CLOSE-FILE
           EXIT PROGRAM.

       OPEN-FILE.
           OPEN INPUT EMP-TABLE
           IF WS-FS NOT = '00'
              DISPLAY 'ERROR OPENING TABLE. FILE STATUS: ' WS-FS
           END-IF.

       READ-RECORD.
           MOVE LS-EMP-NO TO TB-EMP-NO
           READ EMP-TABLE KEY IS TB-EMP-NO
               INVALID KEY
                   MOVE SPACES TO LS-EMP-NAME
                   MOVE ZEROS TO LS-EMP-SALARY
                   MOVE SPACES TO LS-EMP-DEPT
                   DISPLAY 'EMPLOYEE NOT FOUND: ' LS-EMP-NO
               NOT INVALID KEY
                   MOVE TB-EMP-NAME TO LS-EMP-NAME
                   MOVE TB-EMP-SALARY TO LS-EMP-SALARY
                   MOVE TB-EMP-DEPT TO LS-EMP-DEPT
           END-READ.

       CLOSE-FILE.
           CLOSE EMP-TABLE.