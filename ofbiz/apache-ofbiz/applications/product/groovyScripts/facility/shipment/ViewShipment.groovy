/*
 * Licensed to the Apache Software Foundation (ASF) under one
 * or more contributor license agreements.  See the NOTICE file
 * distributed with this work for additional information
 * regarding copyright ownership.  The ASF licenses this file
 * to you under the Apache License, Version 2.0 (the
 * "License"); you may not use this file except in compliance
 * with the License.  You may obtain a copy of the License at
 *
 * http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing,
 * software distributed under the License is distributed on an
 * "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY
 * KIND, either express or implied.  See the License for the
 * specific language governing permissions and limitations
 * under the License.
 */

import org.apache.ofbiz.entity.condition.*
import org.apache.ofbiz.entity.util.EntityUtil
import org.apache.ofbiz.party.contact.ContactHelper

shipmentId = parameters.shipmentId
if (!shipmentId) {
    shipmentId = request.getAttribute("shipmentId")
}
shipment = from("Shipment").where("shipmentId", shipmentId).queryOne()

context.shipmentId = shipmentId
context.shipment = shipment

if (shipment) {
    context.shipmentType = shipment.getRelatedOne("ShipmentType", false)
    context.statusItem = shipment.getRelatedOne("StatusItem", false)
    context.primaryOrderHeader = shipment.getRelatedOne("PrimaryOrderHeader", false)
    context.toPerson = shipment.getRelatedOne("ToPerson", false)
    context.toPartyGroup = shipment.getRelatedOne("ToPartyGroup", false)
    context.fromPerson = shipment.getRelatedOne("FromPerson", false)
    context.fromPartyGroup = shipment.getRelatedOne("FromPartyGroup", false)
    context.originFacility = shipment.getRelatedOne("OriginFacility", false)
    context.destinationFacility = shipment.getRelatedOne("DestinationFacility", false)
    context.originPostalAddress = shipment.getRelatedOne("OriginPostalAddress", false)
    context.destinationPostalAddress = shipment.getRelatedOne("DestinationPostalAddress", false)
    context.originTelecomNumber = shipment.getRelatedOne("OriginTelecomNumber", false)
    context.destinationTelecomNumber = shipment.getRelatedOne("DestinationTelecomNumber", false)
}
order=from('OrderItemBilling').where("orderId",context.primaryOrderHeader.orderId).queryFirst()
orderItem=from('OrderItem').where("orderId",context.primaryOrderHeader.orderId).queryFirst()
context.customerPo=null
if(orderItem.quoteId){
context.customerPo=from('CustomerPurchaseOrderDetail').where("quoteId",orderItem.quoteId).queryFirst()
}
if (order && order.invoiceId) {
    context.invoice = from('Invoice')
                        .where("invoiceId", order.invoiceId)
                        .queryFirst()
}

// Load the Party GenericValue first
context.shipmentDetailsVehicle=from('ShipmentAttribute').where(['shipmentId':shipmentId,'attrName':'Vehicle No']).queryFirst()
context.shipmentDetailsRemarks=from('ShipmentAttribute').where(['shipmentId':shipmentId,'attrName':'Remarks']).queryFirst()
context.shipmentDetailsDispatch=from('ShipmentAttribute').where(['shipmentId':shipmentId,'attrName':'Dispatch Through']).queryFirst()
def partyTo = delegator.findOne("Party", [partyId: shipment.partyIdTo], false)
if(partyTo){
    context.vendorCode=from('PartyIdentification').where(['partyId':partyTo.partyId,'partyIdentificationTypeId':"VENDOR_CODE"]).queryFirst()
    context.customerTaxCode=from('PartyTaxAuthInfo').where('partyId',partyTo.partyId).queryFirst()
    def addressConsignee = null
    def contactMechs = ContactHelper.getContactMech(partyTo, "CONSIGNEE_LOCATION", "POSTAL_ADDRESS", false)

    if (contactMechs) {   // ensures not null and not empty
        addressConsignee = EntityUtil.getFirst(contactMechs)

    }

    if (addressConsignee) {
        def toConsignee = addressConsignee.getRelatedOne("PostalAddress", false)
        logInfo("Address: " + toConsignee)
        context.postalAddress = toConsignee
    }

}
// check permission
hasPermission = false
if (security.hasEntityPermission("FACILITY", "_VIEW", userLogin)) {
    hasPermission = true
} else {
    if (shipment) {
        if (shipment.primaryOrderId) {
            // allow if userLogin is associated with the primaryOrderId with the SUPPLIER_AGENT roleTypeId
            orderRole = from("OrderRole").where("orderId", shipment.primaryOrderId, "partyId", userLogin.partyId, "roleTypeId", "SUPPLIER_AGENT").queryOne()
            if (orderRole) {
                hasPermission = true
            }
        }
    }
}
context.hasPermission = hasPermission
