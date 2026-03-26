if(custRequestItems){
    int counter = 1;
custRequestItems?.each { item ->
    item.reservPersons = counter++;
}
context.custRequestItems = custRequestItems;
}