package org.apache.ofbiz.example

import org.apache.ofbiz.service.ServiceUtil
import org.apache.ofbiz.base.util.Debug
import org.apache.ofbiz.entity.condition.EntityCondition
import org.apache.ofbiz.entity.condition.EntityOperator

def getCurrentUserPermissions() {

    def delegator = context.delegator
    def userLogin = context.userLogin

    if (!userLogin) {
        return ServiceUtil.returnError("User not logged in")
    }

    try {
        String userLoginId = userLogin.userLoginId

        def resultMap = [
                userLoginId: userLoginId,
                partyId    : null,
                groups     : [],
                permissions: []
        ]

        // ✅ Fetch from UserLoginAndSecurityGroup (ACTIVE only)
        def condition = EntityCondition.makeCondition([
                EntityCondition.makeCondition("userLoginId", EntityOperator.EQUALS, userLoginId),
                EntityCondition.makeCondition("thruDate", EntityOperator.EQUALS, null)
        ], EntityOperator.AND)

        def userGroups = delegator.findList(
                "UserLoginAndSecurityGroup",
                condition,
                ["groupId", "partyId"] as Set,   // ✅ correct
                null,
                null,
                false
        )

        def groupIds = []
        def partyId = null

        userGroups.each { rec ->
            groupIds.add(rec.groupId)
            if (!partyId) {
                partyId = rec.partyId
            }
        }

        resultMap.groups = groupIds ?: []
        resultMap.partyId = partyId

        // ✅ Fetch permissions using groupIds
        if (groupIds && !groupIds.isEmpty()) {

            def permCondition = EntityCondition.makeCondition(
                    "groupId",
                    EntityOperator.IN,
                    groupIds
            )

            def perms = delegator.findList(
                    "SecurityGroupPermission",
                    permCondition,
                    ["permissionId"] as Set,
                    null,
                    null,
                    false
            )

            resultMap.permissions = perms.collect { it.permissionId }
                    .unique()
                    .sort()
        }

        // ✅ Proper return (OFBiz compatible)
        Map result = ServiceUtil.returnSuccess()
        result.put("userSecurity", resultMap)
        return result

    } catch (Exception e) {
        Debug.logError(e, "Error fetching current user permissions", "UserSecurityService")
        return ServiceUtil.returnError("Error: ${e.message}")
    }
}