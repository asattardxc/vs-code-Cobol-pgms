       IDENTIFICATION DIVISION.
       PROGRAM-ID. ABDMAIN.
       
       ENVIRONMENT DIVISION.
       INPUT-OUTPUT SECTION.
       FILE-CONTROL.
           SELECT EMP-FILE
           ASSIGN TO 'EMPFILE'
           ORGANIZATION IS SEQUENTIAL
           ACCESS MODE IS SEQUENTIAL
           FILE STATUS IS WS-FS.

       DATA DIVISION.
       FILE SECTION.
       FD  EMP-FILE.
       01  EMP-RECORD.
           05 EMP-NO              PIC X(5).

       WORKING-STORAGE SECTION.
       01  WS-FS                  PIC X(2).
       01  WS-EOF                 PIC X(1) VALUE 'N'.
       
       01  WS-EMP-DETAILS.
           05 WS-EMP-NAME         PIC X(30).
           05 WS-EMP-SALARY       PIC 9(7)V99.
           05 WS-EMP-DEPT         PIC X(20).

       PROCEDURE DIVISION.
       MAIN-PARA.
           PERFORM OPEN-FILES
           PERFORM PROCESS-RECORDS UNTIL WS-EOF = 'Y'
           PERFORM CLOSE-FILES
           STOP RUN.

       OPEN-FILES.
           OPEN INPUT EMP-FILE
           IF WS-FS NOT = '00'
              DISPLAY 'ERROR OPENING FILE. FILE STATUS: ' WS-FS
              MOVE 'Y' TO WS-EOF
           END-IF.

       PROCESS-RECORDS.
           READ EMP-FILE
               AT END
                   MOVE 'Y' TO WS-EOF
               NOT AT END
                   PERFORM CALL-SUBPROGRAM
           END-READ.

       CALL-SUBPROGRAM.
           CALL 'ABDSUB' USING EMP-NO,
                              WS-EMP-NAME,
                              WS-EMP-SALARY,
                              WS-EMP-DEPT

           DISPLAY 'EMPLOYEE DETAILS:'
           DISPLAY 'EMPLOYEE NUMBER: ' EMP-NO
           DISPLAY 'NAME          : ' WS-EMP-NAME
           DISPLAY 'SALARY        : ' WS-EMP-SALARY
           DISPLAY 'DEPARTMENT    : ' WS-EMP-DEPT
           DISPLAY ' '.

       CLOSE-FILES.
           CLOSE EMP-FILE.