package  com.inm.mba.framework.ussd.util;

import com.infosys.mba.utils.FilePropertyManager;
import com.infosys.mbanking.common.util.DBConnectionHelper;
import com.inm.mba.framework.ussd.util.ApplicationConstants;
import com.inm.mba.framework.ussd.util.ApplicationNonFatalException;
import com.inm.mba.framework.ussd.util.SessionInfo;
import com.inm.mba.framework.ussd.util.SessionKey;
import com.inm.mba.framework.ussd.util.StringByteConverter;
import com.inm.mba.framework.ussd.util.USSDSessionDAO;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.ObjectInputStream;
import java.io.ObjectOutputStream;
import java.io.UnsupportedEncodingException;
import java.sql.Blob;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.Locale;

public class USSDSessionDAO {
  private static final String SQLSERVER_DATABASE = "SQLServer";
  
  private static final String ORACLE_DATABASE = "Oracle";
  
  private static String dbName = null;
  
  private static final byte[] EMPTY_BINARY_ARRAY = new byte[0];
  
  private static final int chunkSize = 8192;
  
  private static String characterEncoding = "ISO-8859-1";
  
  private Connection cConnection;
  
  public USSDSessionDAO(Connection paramConnection) {
    this.cConnection = paramConnection;
    init();
  }
  
  public void init() {
    dbName = FilePropertyManager.getProperty("DB_TYPE", "mBanking.properties");
  }
  
  public SessionInfo findByPrimaryKey(SessionKey paramSessionKey) throws ApplicationNonFatalException {
    validateKey(paramSessionKey);
    SessionInfo sessionInfo = new SessionInfo();
    StringBuffer stringBuffer = new StringBuffer();
    stringBuffer.append("SELECT * ");
    stringBuffer.append("FROM USDT ");
    stringBuffer.append("WHERE ");
    stringBuffer.append("MOBILE_NO = ? ");
    try {
      if (this.cConnection.isClosed())
        this.cConnection = DBConnectionHelper.getConnection(); 
      PreparedStatement preparedStatement = this.cConnection.prepareStatement(stringBuffer.toString());
      preparedStatement.setString(1, paramSessionKey.getMobileNo());
      ResultSet resultSet = preparedStatement.executeQuery();
      if (resultSet.next()) {
        sessionInfo.setMobileNo(resultSet.getString("MOBILE_NO"));
        sessionInfo.setSessionId(resultSet.getString("SESSION_ID"));
        sessionInfo.setCreationTime(resultSet.getTimestamp("CREATION_TIME"));
        ByteArrayInputStream byteArrayInputStream = new ByteArrayInputStream(getBinary(resultSet, "USSD_SESSION"));
        try {
          ObjectInputStream objectInputStream = new ObjectInputStream(byteArrayInputStream);
          sessionInfo = (SessionInfo)objectInputStream.readObject();
        } catch (IOException iOException) {
          iOException.printStackTrace();
          if (iOException instanceof java.io.InvalidClassException) {
            delete(paramSessionKey);
            throw new ApplicationNonFatalException("User does not exists", ApplicationConstants.RECORD_DOESNOT_EXISTS);
          } 
          throw new ApplicationNonFatalException("IO exception", ApplicationConstants.IO_EXCEPTION);
        } catch (ClassNotFoundException classNotFoundException) {
          classNotFoundException.printStackTrace();
          throw new ApplicationNonFatalException("Class not found exception", ApplicationConstants.CLASS_NOT_FOUND_EXCEPTION);
        } 
        if (resultSet.getString("SESSION_VALID").equals("Y")) {
          sessionInfo.setValidSession(true);
        } else {
          sessionInfo.setValidSession(false);
        } 
        sessionInfo.setRModTime(resultSet.getTimestamp("RMOD_TIME"));
        sessionInfo.setFreeText1(resultSet.getString("FREE_TEXT_1"));
        sessionInfo.setFreeText2(resultSet.getString("FREE_TEXT_2"));
        sessionInfo.setFreeText3(resultSet.getString("FREE_TEXT_3"));
      } else {
        throw new ApplicationNonFatalException("User does not exists", ApplicationConstants.RECORD_DOESNOT_EXISTS);
      } 
      resultSet.next();
      preparedStatement.close();
      resultSet.close();
    } catch (SQLException sQLException) {
      DBConnectionHelper.closeConnection(this.cConnection);
      System.err.println("SQLException: " + sQLException.getMessage());
      sQLException.printStackTrace();
      try {
        if (this.cConnection.isClosed())
          DBConnectionHelper.closeConnection(this.cConnection); 
      } catch (SQLException sQLException1) {
        sQLException1.printStackTrace();
      } 
    } finally {
      try {
        if (!this.cConnection.isClosed())
          DBConnectionHelper.closeConnection(this.cConnection); 
      } catch (SQLException sQLException) {
        sQLException.printStackTrace();
      } 
    } 
    return sessionInfo;
  }
  
  public SessionInfo create(SessionInfo paramSessionInfo) throws ApplicationNonFatalException {
    byte b = 1;
    Timestamp timestamp1 = null;
    try {
      timestamp1 = new Timestamp((new SimpleDateFormat("dd-MMM-yyyy hh:mm:ss", Locale.ENGLISH)).parse("01-JAN-1900 00:00:00").getTime());
    } catch (ParseException parseException) {
      parseException.printStackTrace();
    } 
    Date date = new Date();
    Timestamp timestamp2 = new Timestamp(date.getTime());
    StringBuffer stringBuffer = new StringBuffer();
    stringBuffer.append("INSERT INTO USDT VALUES(");
    stringBuffer.append(" ? , ? , ? , ? , ? ,");
    stringBuffer.append(" ? , ? , ? , ? )");
    try {
      if (this.cConnection.isClosed())
        this.cConnection = DBConnectionHelper.getConnection(); 
      PreparedStatement preparedStatement = this.cConnection.prepareStatement(stringBuffer.toString());
      ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
      try {
        ObjectOutputStream objectOutputStream = new ObjectOutputStream(byteArrayOutputStream);
        objectOutputStream.writeObject(paramSessionInfo);
        objectOutputStream.flush();
        objectOutputStream.close();
      } catch (IOException iOException) {
        iOException.printStackTrace();
      } 
      byte[] arrayOfByte = byteArrayOutputStream.toByteArray();
      preparedStatement.setString(b++, paramSessionInfo.getMobileNo());
      preparedStatement.setString(b++, paramSessionInfo.getSessionId());
      preparedStatement.setTimestamp(b++, paramSessionInfo.getCreationTime());
      preparedStatement.setObject(b++, arrayOfByte);
      if (paramSessionInfo.isValidSession()) {
        preparedStatement.setString(b++, "Y");
      } else {
        preparedStatement.setString(b++, "N");
      } 
      preparedStatement.setTimestamp(b++, paramSessionInfo.getRModTime());
      preparedStatement.setString(b++, paramSessionInfo.getFreeText1());
      preparedStatement.setString(b++, paramSessionInfo.getFreeText2());
      preparedStatement.setString(b++, paramSessionInfo.getFreeText3());
      preparedStatement.executeUpdate();
      preparedStatement.close();
      if(!this.cConnection.getAutoCommit())
    	  this.cConnection.commit();
    } catch (SQLException sQLException) {
      DBConnectionHelper.closeConnection(this.cConnection);
      System.err.println("SQLException: " + sQLException.getMessage());
      sQLException.printStackTrace();
      try {
        if (this.cConnection.isClosed())
          DBConnectionHelper.closeConnection(this.cConnection); 
      } catch (SQLException sQLException1) {
        sQLException1.printStackTrace();
      } 
    } finally {
      try {
        if (!this.cConnection.isClosed())
          DBConnectionHelper.closeConnection(this.cConnection); 
      } catch (SQLException sQLException) {
        sQLException.printStackTrace();
      } 
    } 
    return paramSessionInfo;
  }
  
  public SessionInfo store(SessionKey paramSessionKey, SessionInfo paramSessionInfo, boolean paramBoolean) throws ApplicationNonFatalException {
    byte b = 1;
    Timestamp timestamp = null;
    try {
      timestamp = new Timestamp((new SimpleDateFormat("dd-MMM-yyyy hh:mm:ss", Locale.ENGLISH)).parse("15-AUG-1947 00:00:00").getTime());
    } catch (ParseException parseException) {
      parseException.printStackTrace();
    } 
    StringBuffer stringBuffer = new StringBuffer();
    stringBuffer.append("UPDATE USDT SET");
    stringBuffer.append(" MOBILE_NO = ? ,");
    stringBuffer.append(" SESSION_ID = ? ,");
    stringBuffer.append(" CREATION_TIME = ? ,");
    stringBuffer.append(" USSD_SESSION = ? ,");
    stringBuffer.append(" SESSION_VALID = ? ,");
    stringBuffer.append(" RMOD_TIME = ? ,");
    stringBuffer.append(" FREE_TEXT_1 = ? ,");
    stringBuffer.append(" FREE_TEXT_2 = ? ,");
    stringBuffer.append(" FREE_TEXT_3 = ? ");
    stringBuffer.append(" WHERE ");
    stringBuffer.append(" MOBILE_NO  = ? ");
    if (paramBoolean)
      stringBuffer.append(" AND SESSION_ID  = ? "); 
    try {
      if (this.cConnection.isClosed())
        this.cConnection = DBConnectionHelper.getConnection(); 
      PreparedStatement preparedStatement = this.cConnection.prepareStatement(stringBuffer.toString());
      preparedStatement.setString(b++, paramSessionInfo.getMobileNo());
      preparedStatement.setString(b++, paramSessionInfo.getSessionId());
      preparedStatement.setTimestamp(b++, paramSessionInfo.getCreationTime());
      ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
      try {
        ObjectOutputStream objectOutputStream = new ObjectOutputStream(byteArrayOutputStream);
        objectOutputStream.writeObject(paramSessionInfo);
        objectOutputStream.flush();
        objectOutputStream.close();
      } catch (IOException iOException) {
        iOException.printStackTrace();
      } 
      byte[] arrayOfByte = byteArrayOutputStream.toByteArray();
      preparedStatement.setObject(b++, arrayOfByte);
      if (paramSessionInfo.isValidSession()) {
        preparedStatement.setString(b++, "Y");
      } else {
        preparedStatement.setString(b++, "N");
      } 
      preparedStatement.setTimestamp(b++, paramSessionInfo.getRModTime());
      preparedStatement.setString(b++, paramSessionInfo.getFreeText1());
      preparedStatement.setString(b++, paramSessionInfo.getFreeText2());
      preparedStatement.setString(b++, paramSessionInfo.getFreeText3());
      preparedStatement.setString(b++, paramSessionInfo.getMobileNo());
      if (paramBoolean)
        preparedStatement.setString(b++, paramSessionInfo.getSessionId()); 
      int i = preparedStatement.executeUpdate();
      if (i == 0)
        throw new ApplicationNonFatalException("User does not exists", ApplicationConstants.RECORD_DOESNOT_EXISTS); 
      preparedStatement.close();
      if(!this.cConnection.getAutoCommit())
    	  this.cConnection.commit();
    } catch (SQLException sQLException) {
      DBConnectionHelper.closeConnection(this.cConnection);
      System.err.println("SQLException: " + sQLException.getMessage());
      sQLException.printStackTrace();
      try {
        if (this.cConnection.isClosed())
          DBConnectionHelper.closeConnection(this.cConnection); 
      } catch (SQLException sQLException1) {
        sQLException1.printStackTrace();
      } 
    } finally {
      try {
        if (!this.cConnection.isClosed())
          DBConnectionHelper.closeConnection(this.cConnection); 
      } catch (SQLException sQLException) {
        sQLException.printStackTrace();
      } 
    } 
    return paramSessionInfo;
  }
  
  public void delete(SessionKey paramSessionKey) throws ApplicationNonFatalException {
    validateKey(paramSessionKey);
    int i = 0;
    SessionInfo sessionInfo = new SessionInfo();
    StringBuffer stringBuffer = new StringBuffer();
    stringBuffer.append("DELETE ");
    stringBuffer.append("FROM USDT ");
    stringBuffer.append("WHERE ");
    stringBuffer.append("MOBILE_NO = ? ");
    try {
      if (this.cConnection.isClosed())
        this.cConnection = DBConnectionHelper.getConnection(); 
      PreparedStatement preparedStatement = this.cConnection.prepareStatement(stringBuffer.toString());
      preparedStatement.setString(1, paramSessionKey.getMobileNo());
      i = preparedStatement.executeUpdate();
      preparedStatement.close();
      if(!this.cConnection.getAutoCommit())
    	  this.cConnection.commit();
    } catch (SQLException sQLException) {
      DBConnectionHelper.closeConnection(this.cConnection);
      System.err.println("SQLException: " + sQLException.getMessage());
      sQLException.printStackTrace();
      try {
        if (this.cConnection.isClosed())
          return; 
        DBConnectionHelper.closeConnection(this.cConnection);
      } catch (SQLException sQLException1) {
        sQLException1.printStackTrace();
      } 
    } finally {
      try {
        if (!this.cConnection.isClosed())
          DBConnectionHelper.closeConnection(this.cConnection); 
      } catch (SQLException sQLException) {
        sQLException.printStackTrace();
      } 
    } 
  }
  
  private void validateKey(SessionKey paramSessionKey) throws ApplicationNonFatalException {
    if (paramSessionKey.getMobileNo() == null || paramSessionKey.getMobileNo().equals(""))
      throw new ApplicationNonFatalException("Username is mandatory", ApplicationConstants.FIELD_IS_MANDATORY); 
  }
  
  public static byte[] getBinary(ResultSet paramResultSet, String paramString) throws SQLException {
    byte[] arrayOfByte = null;
    InputStream inputStream = null;
    try {
      if (dbName.equalsIgnoreCase("Oracle")) {
        Blob blob = paramResultSet.getBlob(paramString);
        if (blob == null)
          return EMPTY_BINARY_ARRAY; 
        if (blob.length() < 2147483647L) {
          arrayOfByte = blob.getBytes(1L, (int)blob.length());
        } else {
          inputStream = blob.getBinaryStream();
          arrayOfByte = getBytesFromInputStream(inputStream);
        } 
      } else if (dbName.equalsIgnoreCase("SQLServer")) {
        arrayOfByte = getBytesFromInputStream(paramResultSet.getString(paramString));
      } 
    } catch (ApplicationNonFatalException applicationNonFatalException) {
      applicationNonFatalException.printStackTrace();
    } finally {
      if (inputStream != null)
        try {
          inputStream.close();
        } catch (IOException iOException) {} 
    } 
    return arrayOfByte;
  }
  
  private static byte[] getBytesFromInputStream(InputStream paramInputStream) throws ApplicationNonFatalException {
    if (paramInputStream == null)
      return EMPTY_BINARY_ARRAY; 
    try {
      ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
      byte[] arrayOfByte = new byte[8192];
      while (paramInputStream.read(arrayOfByte) != -1)
        byteArrayOutputStream.write(arrayOfByte); 
      paramInputStream.close();
      return byteArrayOutputStream.toByteArray();
    } catch (IOException iOException) {
      throw new ApplicationNonFatalException("Error while reading byte stream", ApplicationConstants.IO_EXCEPTION);
    } 
  }
  
  private static byte[] getBytesFromInputStream(String paramString) throws ApplicationNonFatalException {
    try {
      return (paramString == null) ? EMPTY_BINARY_ARRAY : StringByteConverter.convertStringtoByteArray(paramString, characterEncoding);
    } catch (UnsupportedEncodingException unsupportedEncodingException) {
      throw new ApplicationNonFatalException("Error while reading byte stream", ApplicationConstants.CHAR_SET_EXCEPTION);
    } 
  }
  
  public static void setBinary(PreparedStatement paramPreparedStatement, int paramInt, byte[] paramArrayOfbyte) throws SQLException, ApplicationNonFatalException {
    if (dbName.equalsIgnoreCase("SQLServer")) {
      setBinaryForSQLServer(paramPreparedStatement, paramInt, paramArrayOfbyte);
    } else if (dbName.equalsIgnoreCase("Oracle")) {
      setBinaryForOracle(paramPreparedStatement, paramInt, paramArrayOfbyte);
    } 
  }
  
  private static void setBinaryForSQLServer(PreparedStatement paramPreparedStatement, int paramInt, byte[] paramArrayOfbyte) throws SQLException, ApplicationNonFatalException {
    if (paramArrayOfbyte != null) {
      try {
        paramPreparedStatement.setNCharacterStream(paramInt, new InputStreamReader(new ByteArrayInputStream(paramArrayOfbyte), characterEncoding));
      } catch (UnsupportedEncodingException unsupportedEncodingException) {
        throw new ApplicationNonFatalException("Error while reading byte stream", ApplicationConstants.CHAR_SET_EXCEPTION);
      } 
    } else {
      paramPreparedStatement.setAsciiStream(paramInt, (InputStream)null, 0);
    } 
  }
  
  private static void setBinaryForOracle(PreparedStatement paramPreparedStatement, int paramInt, byte[] paramArrayOfbyte) throws SQLException {
    if (paramArrayOfbyte != null) {
      paramPreparedStatement.setObject(paramInt, paramArrayOfbyte);
    } else {
      paramPreparedStatement.setObject(paramInt, (Object)null);
    } 
  }
}
