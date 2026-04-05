if(custRequestItems){
    int counter = 1;
custRequestItems?.each { item ->
    item.reservPersons = counter++;
}
logInfo("it is working")
context.custRequestItems = custRequestItems;
}