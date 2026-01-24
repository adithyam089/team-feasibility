


requirementId=parameters.requirementId
itemDetails=[:]
taxdetails=[]
if(requirementId){
    orderrelatetoreq=from('OrderRequirementCommitment').where('requirementId',requirementId).queryFirst()
    context.orderId=orderrelatetoreq.orderId
    orderItemDetails=from('OrderItem').where('orderId',orderrelatetoreq.orderId).queryList()
    orderItemDetails.each{data->
        quoteDetail=from('QuoteItem').where(['quoteId':data.quoteId,'productId':data.productId]).queryFirst()
        itemDetails.put("DeliveryDate", quoteDetail.estimatedDeliveryDate)
        itemDetails.put("orderProduct", data)
        taxdetails.add(itemDetails)
    }
    
    logInfo('orderDetails' + taxdetails)
    if(taxdetails){
        context.orderItemDetails=taxdetails
    }else{
        context.orderItemDetails=null
    }
}