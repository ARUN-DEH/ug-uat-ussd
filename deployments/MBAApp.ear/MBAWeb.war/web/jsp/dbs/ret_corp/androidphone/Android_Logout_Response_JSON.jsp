<%


try{	
session.invalidate();
}catch(Exception ex){
	System.out.println("Exception while session.invalidate()");
}

%>
{
	"message": "LOGOUT SUCCESS"
}