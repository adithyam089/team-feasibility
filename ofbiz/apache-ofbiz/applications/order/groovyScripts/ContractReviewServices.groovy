import org.apache.ofbiz.entity.condition.EntityCondition
import org.apache.ofbiz.entity.condition.EntityOperator
import org.apache.ofbiz.base.util.UtilDateTime
import java.sql.Timestamp
import java.text.SimpleDateFormat
import java.util.Calendar

/**
 * ContractReviewServices.groovy
 * Contract Review — CRUD + Approval Flow (IY/S/04)
 *
 * Approval flow mirrors ChangeRegister / InternalAuditNCReport pattern:
 *   DocumentApprovel entity  (docType = "contractReview")
 *   shiftStatusId tracks:  null / "" → pending  |  "Approved"  |  "Rejected"
 *
 * Place at: hot-deploy/yourcomponent/groovyScripts/ContractReviewServices.groovy
 */

def userLogin = context.userLogin
def delegator = delegator

// ============================================================
// COMMON USER LIST (dropdowns / sender pickers)
// ============================================================
context.userLoginList = from("UserLogin").where("enabled", "Y").queryList()

// ============================================================
// CREATE CONTRACT REVIEW
// ============================================================
def createContractReview() {

    logInfo("Creating Contract Review ...")

    def contractReviewId = delegator.getNextSeqId("ContractReview")

    Map<String, Object> data = [
        contractReviewId        : contractReviewId,
        docNo                   : parameters.docNo,
        reviewDate              : parameters.reviewDate,        
        customerPoNo            : parameters.customerPoNo,
        workOrderNo             : parameters.workOrderNo,
        quotationRefNo          : parameters.quotationRefNo,
        gstRate                 : parameters.gstRate,
        row1Acceptable          : parameters.row1Acceptable,
        row1Deviation           : parameters.row1Deviation,
        row2Acceptable          : parameters.row2Acceptable,
        row2Deviation           : parameters.row2Deviation,
        row3Acceptable          : parameters.row3Acceptable,
        row3Deviation           : parameters.row3Deviation,
        row4Acceptable          : parameters.row4Acceptable,
        row4Deviation           : parameters.row4Deviation,
        row5Acceptable          : parameters.row5Acceptable,
        row5Deviation           : parameters.row5Deviation,
        row6Acceptable          : parameters.row6Acceptable,
        row6Deviation           : parameters.row6Deviation,
        row7Acceptable          : parameters.row7Acceptable,
        row7Deviation           : parameters.row7Deviation,
        row8Acceptable          : parameters.row8Acceptable,
        row8Deviation           : parameters.row8Deviation,
        row9Acceptable          : parameters.row9Acceptable,
        row9Deviation           : parameters.row9Deviation,
        row9aAcceptable         : parameters.row9aAcceptable,
        row9aDeviation          : parameters.row9aDeviation,
        row9bAcceptable         : parameters.row9bAcceptable,
        row9bDeviation          : parameters.row9bDeviation,
        row9cAcceptable         : parameters.row9cAcceptable,
        row9cDeviation          : parameters.row9cDeviation,
        row10Acceptable         : parameters.row10Acceptable,
        row10Deviation          : parameters.row10Deviation,
        row11Acceptable         : parameters.row11Acceptable,
        row11Deviation          : parameters.row11Deviation,
        row12Acceptable         : parameters.row12Acceptable,
        row12Deviation          : parameters.row12Deviation,
        row13Acceptable         : parameters.row13Acceptable,
        row13Deviation          : parameters.row13Deviation,
        row14Acceptable         : parameters.row14Acceptable,
        row14Deviation          : parameters.row14Deviation,
        row15Acceptable         : parameters.row15Acceptable,
        row15Deviation          : parameters.row15Deviation,
        row16Acceptable         : parameters.row16Acceptable,
        row16Deviation          : parameters.row16Deviation,
        row17Acceptable         : parameters.row17Acceptable,
        row17Deviation          : parameters.row17Deviation,
        row18Acceptable         : parameters.row18Acceptable ?: "ACCEPTABLE",
        row18Deviation          : parameters.row18Deviation,
        row19Acceptable         : parameters.row19Acceptable,
        row19Deviation          : parameters.row19Deviation,
        row20Acceptable         : parameters.row20Acceptable,
        row20Deviation          : parameters.row20Deviation ?: "-",
        row21Acceptable         : parameters.row21Acceptable,
        row21Deviation          : parameters.row21Deviation,
        row22Acceptable         : parameters.row22Acceptable,
        row22Deviation          : parameters.row22Deviation,
        row23Acceptable         : parameters.row23Acceptable,
        row23Remarks            : parameters.row23Remarks,
        preparedBy              : parameters.preparedBy,
        reviewedBy              : parameters.reviewedBy,
        approvedBy              : parameters.approvedBy,
        status                  : "Send Approval to MR",
        createdByUserLogin      : userLogin?.userLoginId,
        createdDate             : UtilDateTime.nowTimestamp(),
        lastModifiedDate        : UtilDateTime.nowTimestamp(),
        lastModifiedByUserLogin : userLogin?.userLoginId,
    ]

    delegator.create("ContractReview", data)

    // ── Create first approval flow entry ──────────────────────
    if (parameters.sendToApprover) {
        delegator.create("DocumentApprovel", [
            genId    : delegator.getNextSeqId("DocumentApprovel"),
            docId    : contractReviewId,
            docType  : "contractReview",
            statusId : "Send Approval to MR",
            partyId  : parameters.sendToApprover
        ])

        logInfo("Approval flow created for: ${contractReviewId} → ${parameters.sendToApprover}")

        // ── Optional email notification (uncomment when ready) ──
        // def user = from("UserLogin").where("userLoginId", parameters.sendToApprover).queryFirst()
        // def emailpurpose = from("PartyContactMechPurpose")
        //         .where([partyId: user.partyId, contactMechPurposeTypeId: "PRIMARY_EMAIL"])
        //         .queryFirst()
        // def emailDetail = from("PartyAndContactMech")
        //         .where("contactMechId", emailpurpose.contactMechId)
        //         .queryFirst()
        // def sendTo = emailDetail.infoString
        // if (sendTo) {
        //     dispatcher.runAsync("sendEmailNotification", [
        //         userLogin : userLogin,
        //         docId     : contractReviewId,
        //         docType   : "contractReview",
        //         partyId   : parameters.sendToApprover
        //     ])
        // }
    }

    logInfo("Contract Review created: ${contractReviewId}")
    context.contractReviewId = contractReviewId
    context.successMessage   = "Contract Review ${contractReviewId} created successfully."

    return [contractReviewId: contractReviewId]
}

// ============================================================
// UPDATE CONTRACT REVIEW
// ============================================================
def updateContractReview() {

    logInfo("Updating Contract Review: ${parameters.contractReviewId}")

    def contractReview = from("ContractReview")
            .where("contractReviewId", parameters.contractReviewId)
            .queryOne()

    if (!contractReview) {
        logError("Contract Review not found: ${parameters.contractReviewId}")
        context.errorMessage = "Contract Review not found: ${parameters.contractReviewId}"
        return
    }

    contractReview.customerPoNo   = parameters.customerPoNo
    contractReview.workOrderNo    = parameters.workOrderNo
    contractReview.quotationRefNo = parameters.quotationRefNo
    contractReview.gstRate        = parameters.gstRate
    contractReview.row1Acceptable  = parameters.row1Acceptable
    contractReview.row1Deviation   = parameters.row1Deviation
    contractReview.row2Acceptable  = parameters.row2Acceptable
    contractReview.row2Deviation   = parameters.row2Deviation
    contractReview.row3Acceptable  = parameters.row3Acceptable
    contractReview.row3Deviation   = parameters.row3Deviation
    contractReview.row4Acceptable  = parameters.row4Acceptable
    contractReview.row4Deviation   = parameters.row4Deviation
    contractReview.row5Acceptable  = parameters.row5Acceptable
    contractReview.row5Deviation   = parameters.row5Deviation
    contractReview.row6Acceptable  = parameters.row6Acceptable
    contractReview.row6Deviation   = parameters.row6Deviation
    contractReview.row7Acceptable  = parameters.row7Acceptable
    contractReview.row7Deviation   = parameters.row7Deviation
    contractReview.row8Acceptable  = parameters.row8Acceptable
    contractReview.row8Deviation   = parameters.row8Deviation
    contractReview.row9Acceptable  = parameters.row9Acceptable
    contractReview.row9Deviation   = parameters.row9Deviation
    contractReview.row9aAcceptable = parameters.row9aAcceptable
    contractReview.row9aDeviation  = parameters.row9aDeviation
    contractReview.row9bAcceptable = parameters.row9bAcceptable
    contractReview.row9bDeviation  = parameters.row9bDeviation
    contractReview.row9cAcceptable = parameters.row9cAcceptable
    contractReview.row9cDeviation  = parameters.row9cDeviation
    contractReview.row10Acceptable = parameters.row10Acceptable
    contractReview.row10Deviation  = parameters.row10Deviation
    contractReview.row11Acceptable = parameters.row11Acceptable
    contractReview.row11Deviation  = parameters.row11Deviation
    contractReview.row12Acceptable = parameters.row12Acceptable
    contractReview.row12Deviation  = parameters.row12Deviation
    contractReview.row13Acceptable = parameters.row13Acceptable
    contractReview.row13Deviation  = parameters.row13Deviation
    contractReview.row14Acceptable = parameters.row14Acceptable
    contractReview.row14Deviation  = parameters.row14Deviation
    contractReview.row15Acceptable = parameters.row15Acceptable
    contractReview.row15Deviation  = parameters.row15Deviation
    contractReview.row16Acceptable = parameters.row16Acceptable
    contractReview.row16Deviation  = parameters.row16Deviation
    contractReview.row17Acceptable = parameters.row17Acceptable
    contractReview.row17Deviation  = parameters.row17Deviation
    contractReview.row18Acceptable = parameters.row18Acceptable ?: "ACCEPTABLE"
    contractReview.row18Deviation  = parameters.row18Deviation
    contractReview.row19Acceptable = parameters.row19Acceptable
    contractReview.row19Deviation  = parameters.row19Deviation
    contractReview.row20Acceptable = parameters.row20Acceptable
    contractReview.row20Deviation  = parameters.row20Deviation ?: "-"
    contractReview.row21Acceptable = parameters.row21Acceptable
    contractReview.row21Deviation  = parameters.row21Deviation
    contractReview.row22Acceptable = parameters.row22Acceptable
    contractReview.row22Deviation  = parameters.row22Deviation
    contractReview.row23Acceptable = parameters.row23Acceptable
    contractReview.row23Remarks    = parameters.row23Remarks
    contractReview.preparedBy      = parameters.preparedBy
    contractReview.reviewedBy      = parameters.reviewedBy
    contractReview.approvedBy      = parameters.approvedBy
    contractReview.lastModifiedDate        = UtilDateTime.nowTimestamp()
    contractReview.lastModifiedByUserLogin = userLogin?.userLoginId

    contractReview.store()

    logInfo("Contract Review updated: ${parameters.contractReviewId}")
    context.contractReviewId = parameters.contractReviewId
    context.successMessage   = "Contract Review ${parameters.contractReviewId} updated successfully."
}

// ============================================================
// APPROVAL FLOW — Approve / Reject
// mirrors: parameters.approved == "ti" / "re"  in ChangeRegister
// ============================================================
if (parameters.contractReviewId && parameters.approved) {

    logInfo("Approval action [${parameters.approved}] for ContractReview: ${parameters.contractReviewId}")

    def contractReview = from("ContractReview")
            .where("contractReviewId", parameters.contractReviewId)
            .queryOne()

    if (!contractReview) {
        logError("Contract Review not found for approval: ${parameters.contractReviewId}")
        return
    }

    context.contractReview = contractReview

    def documentFlow = from("DocumentApprovel")
            .where("genId", parameters.flowId)
            .queryFirst()

    // ── APPROVE ──────────────────────────────────────────────
    if (parameters.approved == "Approve") {

        if (documentFlow) {
            documentFlow.shiftStatusId  = "Document Approved By MR"
            documentFlow.dateOfApproval = UtilDateTime.nowTimestamp()
            documentFlow.remarksContent = parameters.remarks
            documentFlow.store()

            contractReview.status    = "Document Approved By MR"
            contractReview.approvedBy = userLogin?.userLoginId
            contractReview.store()

            logInfo("ContractReview ${parameters.contractReviewId} approved by ${userLogin?.userLoginId}")
        }

        // Forward to next approver if provided
        if (parameters.senderApprover) {
            delegator.create("DocumentApprovel", [
                genId    : delegator.getNextSeqId("DocumentApprovel"),
                docType  : "contractReview",
                docId    : parameters.contractReviewId,
                statusId : "Document Send To " + parameters.senderApprover,
                partyId  : parameters.senderApprover
            ])

            // ── Optional email (uncomment when ready) ──
            // def user = from("UserLogin").where("userLoginId", parameters.senderApprover).queryFirst()
            // def emailpurpose = from("PartyContactMechPurpose")
            //         .where([partyId: user.partyId, contactMechPurposeTypeId: "PRIMARY_EMAIL"])
            //         .queryFirst()
            // def emailDetail = from("PartyAndContactMech")
            //         .where("contactMechId", emailpurpose.contactMechId)
            //         .queryFirst()
            // def sendTo = emailDetail.infoString
            // if (sendTo) {
            //     dispatcher.runAsync("sendEmailNotification", [
            //         userLogin : userLogin,
            //         docId     : parameters.contractReviewId,
            //         docType   : "contractReview",
            //         partyId   : parameters.senderApprover
            //     ])
            // }
        }
    }

    // ── REJECT ───────────────────────────────────────────────
    if (parameters.approved == "reject") {

        if (documentFlow) {
            documentFlow.shiftStatusId  = "Rejected"
            documentFlow.dateOfApproval = UtilDateTime.nowTimestamp()
            documentFlow.remarksContent = parameters.remarks
            documentFlow.store()

            contractReview.status = "Rejected"
            contractReview.store()

            logInfo("ContractReview ${parameters.contractReviewId} rejected by ${userLogin?.userLoginId}")
        }

        // Send back to originator / specified party
        if (parameters.senderApprover) {
            delegator.create("DocumentApprovel", [
                genId    : delegator.getNextSeqId("DocumentApprovel"),
                docType  : "contractReview",
                docId    : parameters.contractReviewId,
                statusId : "Document is Rejected and Send To " + parameters.senderApprover,
                partyId  : parameters.senderApprover
            ])
        }
    }

    // ── Reload approval state after action ───────────────────
    def shiftCond = EntityCondition.makeCondition([
        EntityCondition.makeCondition("shiftStatusId", EntityOperator.EQUALS, null),
        EntityCondition.makeCondition("shiftStatusId", EntityOperator.EQUALS, "")
    ], EntityOperator.OR)

    def pendingCond = EntityCondition.makeCondition([
        EntityCondition.makeCondition("docId",   EntityOperator.EQUALS, parameters.contractReviewId),
        EntityCondition.makeCondition("partyId", EntityOperator.EQUALS, userLogin?.userLoginId),
        shiftCond
    ], EntityOperator.AND)

    context.approval     = from("DocumentApprovel").where(pendingCond).queryFirst()
    context.approvalList = from("DocumentApprovel")
            .where([docId: parameters.contractReviewId, docType: "contractReview"])
            .queryList()

    logInfo("Approval state reloaded: ${context.approval}")
}

// ============================================================
// VIEW / LOAD SINGLE CONTRACT REVIEW + APPROVAL STATE
// ============================================================
if (parameters.contractReviewId && !parameters.action
        && !parameters.approved && !parameters.printDoc) {

    logInfo("Loading Contract Review: ${parameters.contractReviewId}")

    def contractReview = from("ContractReview")
            .where("contractReviewId", parameters.contractReviewId)
            .queryOne()

    if (!contractReview) {
        logError("Contract Review not found: ${parameters.contractReviewId}")
        context.errorMessage = "Contract Review not found: ${parameters.contractReviewId}"
        return
    }

    context.contractReview   = contractReview
    context.contractReviewId = parameters.contractReviewId

    // Pending approval for the current user
    def shiftCond = EntityCondition.makeCondition([
        EntityCondition.makeCondition("shiftStatusId", EntityOperator.EQUALS, null),
        EntityCondition.makeCondition("shiftStatusId", EntityOperator.EQUALS, "")
    ], EntityOperator.OR)

    def pendingCond = EntityCondition.makeCondition([
        EntityCondition.makeCondition("docId",   EntityOperator.EQUALS, parameters.contractReviewId),
        EntityCondition.makeCondition("partyId", EntityOperator.EQUALS, userLogin?.userLoginId),
        shiftCond
    ], EntityOperator.AND)

    context.approval = from("DocumentApprovel").where(pendingCond).queryFirst()

    // Full approval history for this document
    context.approvalList = from("DocumentApprovel")
            .where([docId: parameters.contractReviewId, docType: "contractReview"])
            .queryList()

    // Remarks from any step
    def remarksCond = EntityCondition.makeCondition([
        EntityCondition.makeCondition("docId",          EntityOperator.EQUALS,     parameters.contractReviewId),
        EntityCondition.makeCondition("partyId",        EntityOperator.EQUALS,     userLogin?.userLoginId),
        EntityCondition.makeCondition("remarksContent", EntityOperator.NOT_EQUAL,  null)
    ], EntityOperator.AND)

    context.remark = from("DocumentApprovel").where(remarksCond).queryFirst()

    logInfo("Contract Review loaded: ${contractReview}")
}

// ============================================================
// SEARCH / LIST
// ============================================================
if (parameters.listAll == "Y" ||
    parameters.customerPoNo   ||
    parameters.workOrderNo    ||
    parameters.quotationRefNo ||
    parameters.preparedBy     ||
    parameters.createdDateFrom ||
    parameters.createdDateTo) {

    logInfo("Searching Contract Reviews ...")

    def conditions = []

    if (parameters.contractReviewId) {
        conditions << EntityCondition.makeCondition(
            "contractReviewId", EntityOperator.LIKE, "%" + parameters.contractReviewId + "%")
    }
    if (parameters.customerPoNo) {
        conditions << EntityCondition.makeCondition(
            "customerPoNo", EntityOperator.LIKE, "%" + parameters.customerPoNo + "%")
    }
    if (parameters.workOrderNo) {
        conditions << EntityCondition.makeCondition(
            "workOrderNo", EntityOperator.LIKE, "%" + parameters.workOrderNo + "%")
    }
    if (parameters.quotationRefNo) {
        conditions << EntityCondition.makeCondition(
            "quotationRefNo", EntityOperator.LIKE, "%" + parameters.quotationRefNo + "%")
    }
    if (parameters.preparedBy) {
        conditions << EntityCondition.makeCondition(
            "preparedBy", EntityOperator.LIKE, "%" + parameters.preparedBy + "%")
    }
    if (parameters.createdDateFrom) {
        try {
            def sdf = new SimpleDateFormat("yyyy-MM-dd")
            sdf.setLenient(false)
            def utilDate = sdf.parse(parameters.createdDateFrom.trim())
            conditions << EntityCondition.makeCondition(
                "createdDate", EntityOperator.GREATER_THAN_EQUAL_TO,
                new Timestamp(utilDate.getTime()))
        } catch (Exception e) {
            logError("Invalid createdDateFrom: ${parameters.createdDateFrom} — ${e.message}")
        }
    }
    if (parameters.createdDateTo) {
        try {
            def sdf = new SimpleDateFormat("yyyy-MM-dd")
            sdf.setLenient(false)
            def utilDate = sdf.parse(parameters.createdDateTo.trim())
            Calendar cal = Calendar.getInstance()
            cal.setTime(utilDate)
            cal.add(Calendar.DAY_OF_MONTH, 1)
            conditions << EntityCondition.makeCondition(
                "createdDate", EntityOperator.LESS_THAN,
                new Timestamp(cal.getTimeInMillis()))
        } catch (Exception e) {
            logError("Invalid createdDateTo: ${parameters.createdDateTo} — ${e.message}")
        }
    }

    def query = from("ContractReview").orderBy("-createdDate")
    if (conditions) {
        query = query.where(EntityCondition.makeCondition(conditions, EntityOperator.AND))
    }

    context.contractReviewList = query.queryList()
    logInfo("Contract Review search count: ${context.contractReviewList?.size()}")
}

// ============================================================
// PRINT / PDF CONTEXT LOAD
// ============================================================
if (parameters.contractReviewId && parameters.printDoc) {

    logInfo("Loading Contract Review for PRINT — id: ${parameters.contractReviewId}")

    def contractReview = from("ContractReview")
            .where("contractReviewId", parameters.contractReviewId)
            .queryOne()

    if (!contractReview) {
        logError("No ContractReview found for PRINT — id: ${parameters.contractReviewId}")
        return
    }

    context.contractReview = contractReview

    // Pending approval for the current user
    def shiftCond = EntityCondition.makeCondition([
        EntityCondition.makeCondition("shiftStatusId", EntityOperator.EQUALS, null),
        EntityCondition.makeCondition("shiftStatusId", EntityOperator.EQUALS, "")
    ], EntityOperator.OR)

    def pendingCond = EntityCondition.makeCondition([
        EntityCondition.makeCondition("docId",   EntityOperator.EQUALS, parameters.contractReviewId),
        EntityCondition.makeCondition("partyId", EntityOperator.EQUALS, userLogin?.userLoginId),
        shiftCond
    ], EntityOperator.AND)

    context.approval = from("DocumentApprovel").where(pendingCond).queryFirst()

    // Full approval list for print footer
    context.approvalList = from("DocumentApprovel")
            .where([docId: parameters.contractReviewId, docType: "contractReview"])
            .queryList()

    logInfo("Contract Review loaded for print: ${contractReview}")
}