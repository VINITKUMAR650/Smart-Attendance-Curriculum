-- CreateTable
CREATE TABLE "StudentActivityInteraction" (
    "id" TEXT NOT NULL PRIMARY KEY,
    "studentId" TEXT NOT NULL,
    "suggestionId" TEXT NOT NULL,
    "status" TEXT NOT NULL,
    "createdAt" DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updatedAt" DATETIME NOT NULL,
    CONSTRAINT "StudentActivityInteraction_studentId_fkey" FOREIGN KEY ("studentId") REFERENCES "StudentProfile" ("id") ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT "StudentActivityInteraction_suggestionId_fkey" FOREIGN KEY ("suggestionId") REFERENCES "ActivitySuggestion" ("id") ON DELETE CASCADE ON UPDATE CASCADE
);

-- CreateIndex
CREATE UNIQUE INDEX "StudentActivityInteraction_studentId_suggestionId_key" ON "StudentActivityInteraction"("studentId", "suggestionId");
