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

    public static void ListUseCaseThree() {
        List<String> leadNames = new List<String>();
        for(Lead lds : [SELECT Id, Name FROM LEAD Where LeadSource = 'Web' AND LeadSource != null]) {
            leadNames.add(lds.Name);
        }
        System.debug('leadNames:::' + leadNames.size());
        System.debug(leadNames);
    }

}