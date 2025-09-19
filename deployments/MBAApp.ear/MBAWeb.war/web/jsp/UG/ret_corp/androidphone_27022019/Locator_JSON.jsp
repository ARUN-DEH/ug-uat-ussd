<%@ include file="CommonInclude.jsp" %>
<mba:set value="${requestScope['UI_CACHE_MANAGER'] }" var="cm" scope="request"></mba:set>
{
		 
        "data": [
        <mba:choose>
                
                                        <mba:forEach items="${ValueObject1}" var="branch" varStatus="loop"  >
                                        
                                        <mba:choose>
                                        <mba:when test='${loop.last}'>
                                        {
                                                        "id": "<mba:out value="${branch.getMSlNo()}"/>",
														"bank_id": "<mba:out value="${branch.getMBankId()}"/>",
														"bank_name": "<mba:out value="${branch.getMBankName()}"/>",
														"state": "<mba:out value="${branch.getMState()}"/>",
														"zip_code" : "<mba:out value="${branch.getMZipCode()}"/>",
														"area": "<mba:out value="${branch.getMArea()}"/>",
														"city" : "<mba:out value="${branch.getMCity()}"/>",
														"latitude": ${branch.getMLatitude()},
														"longitude": ${branch.getMLongitude()},
														"marker": "<mba:out value="${branch.getMMarker()}"/>",
														"type": "<mba:out value="${branch.getMType()}"/>",
														"branch_code": "<mba:out value="${branch.getMBranchCode()}"/>",
														"country": "<mba:out value="${branch.getMCountry()}"/>",
														"postal_address": "<mba:out value="${branch.getMPostalAddress()}"/>",
														"subtype": "<mba:out value="${branch.getMSubType()}"/>",
														"lang_id": "<mba:out value="${branch.getMLangId()}"/>",
														"contact_number": "<mba:out value="${branch.getmContactNumber()}"/>",
														<mba:if test="${not empty branch.getMDistance()}">
														"distance": ${branch.getMDistance()}
														</mba:if>
             
                                        },
                                        </mba:when>
										<mba:otherwise>
										                                        {
                                                        "id": "<mba:out value="${branch.getMSlNo()}"/>",
														"bank_id": "<mba:out value="${branch.getMBankId()}"/>",
														"bank_name": "<mba:out value="${branch.getMBankName()}"/>",
														"state": "<mba:out value="${branch.getMState()}"/>",
														"zip_code" : "<mba:out value="${branch.getMZipCode()}"/>",
														"area": "<mba:out value="${branch.getMArea()}"/>",
														"city" : "<mba:out value="${branch.getMCity()}"/>",
														"latitude": ${branch.getMLatitude()},
														"longitude": ${branch.getMLongitude()},
														"marker": "<mba:out value="${branch.getMMarker()}"/>",
														"type": "<mba:out value="${branch.getMType()}"/>",
														"branch_code": "<mba:out value="${branch.getMBranchCode()}"/>",
														"country": "<mba:out value="${branch.getMCountry()}"/>",
														"postal_address": "<mba:out value="${branch.getMPostalAddress()}"/>",
														"subtype": "<mba:out value="${branch.getMSubType()}"/>",
														"lang_id": "<mba:out value="${branch.getMLangId()}"/>",
														"contact_number": "<mba:out value="${branch.getmContactNumber()}"/>",
														<mba:if test="${not empty branch.getMDistance()}">
														"distance": ${branch.getMDistance()}
														</mba:if>
             
                                        },
										</mba:otherwise>
                                        </mba:choose>
                                        </mba:forEach>
										<mba:forEach items="${ValueObject2}" var="atm" varStatus="loop" >
                                        <mba:choose>
                                        <mba:when test='${loop.last}'>
                                        {
										                "id": "<mba:out value="${atm.getMSlNo()}"/>",
                                                        "bank_id": "<mba:out value="${atm.getMBankId()}"/>",
														"bank_name": "<mba:out value="${atm.getMBankName()}"/>",
														"state": "<mba:out value="${atm.getMState()}"/>",
														"zip_code" : "<mba:out value="${atm.getMZipCode()}"/>",
														"area": "<mba:out value="${atm.getMArea()}"/>",
														"city" : "<mba:out value="${atm.getMCity()}"/>",
														"latitude": ${atm.getMLatitude()},
														"longitude": ${atm.getMLongitude()},
														"marker": "<mba:out value="${atm.getMMarker()}"/>",
														"type": "<mba:out value="${atm.getMType()}"/>",
														"branch_code": "<mba:out value="${atm.getMBranchCode()}"/>",
														"country": "<mba:out value="${atm.getMCountry()}"/>",
														"postal_address": "<mba:out value="${atm.getMPostalAddress()}"/>",
														"subtype": "<mba:out value="${atm.getMSubType()}"/>",
														"lang_id": "<mba:out value="${atm.getMLangId()}"/>",
														"contact_number": "<mba:out value="${atm.getmContactNumber()}"/>",
														<mba:if test="${not empty atm.getMDistance()}">
														"distance": ${atm.getMDistance()}
														</mba:if>
             
                                        }
                                        </mba:when>
										<mba:otherwise>
										                                        {
										                "id": "<mba:out value="${atm.getMSlNo()}"/>",
                                                        "bank_id": "<mba:out value="${atm.getMBankId()}"/>",
														"bank_name": "<mba:out value="${atm.getMBankName()}"/>",
														"state": "<mba:out value="${atm.getMState()}"/>",
														"zip_code" : "<mba:out value="${atm.getMZipCode()}"/>",
														"area": "<mba:out value="${atm.getMArea()}"/>",
														"city" : "<mba:out value="${atm.getMCity()}"/>",
														"latitude": ${atm.getMLatitude()},
														"longitude": ${atm.getMLongitude()},
														"marker": "<mba:out value="${atm.getMMarker()}"/>",
														"type": "<mba:out value="${atm.getMType()}"/>",
														"branch_code": "<mba:out value="${atm.getMBranchCode()}"/>",
														"country": "<mba:out value="${atm.getMCountry()}"/>",
														"postal_address": "<mba:out value="${atm.getMPostalAddress()}"/>",
														"subtype": "<mba:out value="${atm.getMSubType()}"/>",
														"lang_id": "<mba:out value="${atm.getMLangId()}"/>",
														"contact_number": "<mba:out value="${atm.getmContactNumber()}"/>",
														<mba:if test="${not empty atm.getMDistance()}">
														"distance": ${atm.getMDistance()}
														</mba:if>
             
                                        },
										</mba:otherwise>
                                        </mba:choose>
                                        </mba:forEach>
        </mba:choose>
        ],
        "sessKey":"<mba:out name="SESSION_KEY" object="cache"/>",
        "mbParam":"<mba:mbparam/>"
}



