<%@ include file="CommonInclude.jsp" %>

{

"accountNumber":"<mba:out name="ACCOUNT_ID" object="cache" entity="ACCOUNTID"/>",					
"accountNickName":"<mba:out name="ACCOUNT_NICK_NAME" object="cache"/>",						
"subAccountType":"<mba:out name="SUB_ACCOUNT_TYPE" object="cache"/>",					
"message":"<mba:out name="SET_PRIMARY_SUCCESS" object="cache"/>",
"sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
"mbParam":"<mba:mbparam/>"

}