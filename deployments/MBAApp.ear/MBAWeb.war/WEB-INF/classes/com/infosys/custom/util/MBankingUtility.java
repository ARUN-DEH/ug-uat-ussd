
package com.infosys.custom.util;



import java.math.BigDecimal;
import java.text.DecimalFormat;

import com.infosys.mba.framework.cachemanager.ICacheManager;

/**
 * MBankingUtility.java
 * Custom file
 * Purpose: Contains the utilities needed for a transformer.
 *
 */
public class MBankingUtility {


	/**
	 *
	 * @param balance
	 * @author Revathi
	 *  @since 21 March 2013
	 */
	public static String getBalanceDisplay(String balance){

		if(balance != null && !"".equals(balance))
		{
			balance=balance.replace(",", "");
			if (balance.contains("|"))
			{
			String[] balanceArray = balance.split("\\|");
			if(balanceArray.length == 2) {
				BigDecimal bd = new BigDecimal(balanceArray[1]);
				double amount = Double.parseDouble(balanceArray[1]);
		    	DecimalFormat formatter = new DecimalFormat("#,##0.00");
				balanceArray[1]= formatter.format(amount); //bd.toString();
				balance = balanceArray[1]+" "+balanceArray[0];
			}
			}
		} else {
			balance = "";
		}
		return balance;
	}
	/**
	 *
	 * @param sumBal
	 * @author Revathi
	 *  @since 21 March 2013
	 */
	public static String getSumBalanceDisplay(ICacheManager cm, BigDecimal sumBal)  //updated for ticket 695914
	{
		String totalBalance=sumBal.toString();
		return totalBalance;
	}

public static String getSumBalanceDisplay(String sumBal)  //updated for ticket 695914
	{
		return sumBal;
	}

/**
 * Product needs to send mobile number in the below mentioned format
 */

public static String getFormattedMobileNumber(String mobileNumber){
	int size = mobileNumber.length();
	String countryCode = mobileNumber.substring(0, 3);
	while(countryCode.startsWith("0")){
		int countryCodeLength = countryCode.length();
		countryCode = countryCode.substring(1, countryCodeLength);
	}
	String formattedMobileNumber = "+"+countryCode+ "("
			+ mobileNumber.substring(3, 6) + ")"
			+ mobileNumber.substring(6, size);
	
	return formattedMobileNumber;
}

}
