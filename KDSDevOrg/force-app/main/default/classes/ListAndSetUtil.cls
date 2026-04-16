public class ListAndSetUtil {
    public static void ListUseCaseOne() {
        List<String> accountNames = new List<String>();
        for(Account acc: [SELECT Id, Name from Account WHERE Name != null]) {
            accountNames.add(acc.Name);

        }
        System.debug('accountNames:::' + accountNames.size());
        System.debug(accountNames);
    }

    public static void SetUseCaseOne() {
        Set<String> emailAddreses = new Set<String>();
        for(Contact con: [SELECT Id, Name, Email from Contact WHERE Email != null]) {
            emailAddreses.add(con.Email);
        }
        System.debug('emailAddreses:::' + emailAddreses.size());
        System.debug(emailAddreses);
    }

    public static void ListUseCaseTwo() {
        List<Decimal> OppAmounts = new List<Decimal>();
        for(Opportunity opp: [SELECT Id, Amount from Opportunity WHERE ((StageName !='Closed Won' OR  StageName !='Closed Lost') AND Amount != null)]) {
            OppAmounts.add(opp.Amount);
        }
        System.debug('OppAmounts:::' + OppAmounts.size( ));
        System.debug(OppAmounts);
    }

    public static void SetUseCaseTwo() {
        Set<Id> accountIds = new Set<Id>();
        for(Contact con: [SELECT Id, Name, AccountId, Account.Name FROM CONTACT WHERE AccountId != NULL]) {
            accountIds.add(con.AccountId);
            System.debug(con.Account.Name);
        }
        System.debug('accountIds:::' + accountIds.size());
        System.debug(accountIds);
        

    }    

    public static void ListUseCaseThreeSixUseCase() {
        List<String> leadNames = new List<String>();
        for(Lead lds : [SELECT Id, Name FROM LEAD Where LeadSource = 'Web' AND LeadSource != null]) {
            leadNames.add(lds.Name);
        }
        System.debug('leadNames:::' + leadNames.size());
        System.debug(leadNames);
    }

    public static void ListUseCaseFourSeventh() {
        List<String> contactrec = new List<String>();
        for(Contact con : [SELECT Id, MailingState, Phone FROM Contact WHERE MailingState = 'CA'  AND Phone !=null ]) {
            contactrec.add(con.Phone);
        }
        System.debug('contactrec:::' + contactrec.size());
        System.debug(contactrec);
    }

    public static void SetUseCaseThreeEighth() {
        Set<Id> uniquecontactTitleIds = new Set<Id>();
        for(Contact con: [SELECT Id, Title FROM CONTACT Where Title != null]) {
            uniquecontactTitleIds.add(con.Id);
            System.debug(con.Title);
        }
        System.debug('uniquecontactTitleIds:::' + uniquecontactTitleIds.size());
        System.debug(uniquecontactTitleIds);

    }    

    public static void SetUseCaseFourNineth() {
        Set<Id> contactIdswithDuplicateEmail = new Set<Id>();
        List<String> emailList = new List<String>();

        List<AggregateResult> contactIdswithduplicateEmailList = [SELECT count(Id), Email FROM Contact Where EMAIL != NULL GROUP BY EMAIL HAVING count(Id) > 1];

        for(AggregateResult res: contactIdswithduplicateEmailList) {
            emailList.add((String) res.get('Email'));
            System.debug('emailList:::' + emailList);
        }
        //List<Contact> contactListwithDuplicateEmail = [SELECT Id FROM Contact WHERE Email IN :emailList];
        for (Contact con: [SELECT Id FROM Contact WHERE Email IN :emailList]) {
            contactIdswithDuplicateEmail.add(con.Id);
        }
        System.debug('contactIdswithDuplicateEmail:::' + contactIdswithDuplicateEmail.size());
        System.debug(contactIdswithDuplicateEmail);
        
    }

    public static void ListUseCaseFiveTenth() {
        List<String> leadSICCodes = new List<String>();

        //List<AggregateResult> leadSICCodesList = [SELECT count(Id), SICCode__c FROM Lead WHERE SICCode__c != null  Group by SICCode__c];
        //for(AggregateResult leadSICCodesLst : [SELECT count(Id), SICCode__c FROM Lead WHERE SICCode__c != null  Group by SICCode__c]) {
        for(Lead leadSICCodesLst : [SELECT Id, SICCode__c FROM Lead WHERE SICCode__c != null]) {    
            leadSICCodes.add((String) leadSICCodesLst.get('SICCode__c'));
        }
        System.debug('leadSICCodes:::' + leadSICCodes.size());
        System.debug(leadSICCodes);

    }
    public static void SetUseCaseFiveEleventh() {
        Set<Date> uniqueOpportunitiesCloseDateIds = new Set<Date>();
        //List<String> uniqueOpportunitiesCloseDate = new List<String>();
        for(Opportunity opp: [SELECT Id, CloseDate FROM Opportunity WHERE CloseDate != null]) {
            uniqueOpportunitiesCloseDateIds.add(opp.CloseDate);
            
        }
        System.debug('uniqueOpportunitiesCloseDateIds:::' + uniqueOpportunitiesCloseDateIds.size());
        System.debug(uniqueOpportunitiesCloseDateIds);

    }
    public static void ListSetUseCaseSixthTwelve() {
        Set<String> uniqueAccountBillingState = new Set<String>();
        List<String> accountBillingState = new List<String>();
        for(Account acc: [SELECT Id, BillingState FROM ACCOUNT WHERE BillingState != null order by BillingState]) {
            uniqueAccountBillingState.add(acc.billingState);

}
        accountBillingState = new List<String>(uniqueAccountBillingState);


        System.debug('uniqueAccountBillingState:::' + uniqueAccountBillingState.size());
        System.debug(uniqueAccountBillingState);
        System.debug('accountBillingState:::' + accountBillingState.size());
        System.debug(accountBillingState);
    }
}