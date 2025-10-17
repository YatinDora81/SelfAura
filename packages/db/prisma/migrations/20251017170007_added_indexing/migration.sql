/*
  Warnings:

  - The `description` column on the `Packs` table would be dropped and recreated. This will lead to data loss if there is data in the column.

*/
-- AlterTable
ALTER TABLE "Packs" DROP COLUMN "description",
ADD COLUMN     "description" TEXT[] DEFAULT ARRAY[]::TEXT[];

-- CreateIndex
CREATE INDEX "CreditHistory_userId_idx" ON "CreditHistory"("userId");

-- CreateIndex
CREATE INDEX "CreditHistory_modelId_idx" ON "CreditHistory"("modelId");

-- CreateIndex
CREATE INDEX "CreditHistory_imageId_idx" ON "CreditHistory"("imageId");

-- CreateIndex
CREATE INDEX "Images_falAiRequestId_idx" ON "Images"("falAiRequestId");

-- CreateIndex
CREATE INDEX "Images_modalId_idx" ON "Images"("modalId");

-- CreateIndex
CREATE INDEX "Images_userId_idx" ON "Images"("userId");

-- CreateIndex
CREATE INDEX "Modal_falAiRequestId_idx" ON "Modal"("falAiRequestId");

-- CreateIndex
CREATE INDEX "Modal_userId_idx" ON "Modal"("userId");

-- CreateIndex
CREATE INDEX "Prompts_packId_idx" ON "Prompts"("packId");

-- CreateIndex
CREATE INDEX "Transaction_userId_idx" ON "Transaction"("userId");

-- CreateIndex
CREATE INDEX "Transaction_planId_idx" ON "Transaction"("planId");

-- CreateIndex
CREATE INDEX "Transaction_paymentId_idx" ON "Transaction"("paymentId");

-- CreateIndex
CREATE INDEX "Transaction_orderId_idx" ON "Transaction"("orderId");

-- CreateIndex
CREATE INDEX "UserCredits_userId_idx" ON "UserCredits"("userId");
