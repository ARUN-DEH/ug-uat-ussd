<%@ include file="CommonInclude.jsp" %>
<Android_Error>
      <abc>
            <Type>Custom</Type>
            <DataTypeName>ErrorMessages</DataTypeName>
            <Data>
            <Message><mba:out name="ERROR_MESSAGE" object="cache"/></Message>   
            <Style></Style>
            <Button>Ok</Button>                 
			<Style></Style>
            </Data>
      </abc>
      <SessKey><mba:out name="SESSION_KEY" object="cache"/></SessKey>
   <mba:mbparam/>
</Android_Error>
