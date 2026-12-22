package iit.hdwp.mn.vo;

import java.util.List;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;

import iit.hdwp.cm.vo.CommonVO;

@JsonIgnoreProperties(ignoreUnknown=true)
public class UserInfoVO extends CommonVO {

	private String userKey;
    private long   userCd          ; /* 사용자코드               NUMBER(22)     */
    private String hdOrgchtJobYn   ; /* 현대백화점업무YN_N겸직   VARCHAR2(1)    */
    private String userId          ; /* 사용자ID_사번            VARCHAR2(20)   */
    private String labSeYn         ; /* 연구소구분YN_Y연구소     VARCHAR2(1)    */
    private String userNm          ; /* 사용자명                 VARCHAR2(100)  */
    private String brofc           ; /* 점_P05                   VARCHAR2(20)   */
    private String deptCd          ; /* 부서코드                 VARCHAR2(20)   */
    private String positonCd       ; /* 직위코드                 VARCHAR2(6)    */
    private String roleCd          ; /* 직책코드                 VARCHAR2(7)    */
    private String userMail        ; /* 사용자mail               VARCHAR2(200)  */
    private String officeTel       ; /* 사무실번호               VARCHAR2(100)  */
    private String mobileTel       ; /* 핸드폰번호               VARCHAR2(100)  */
    private long   sortkey         ; /* SORTKEY                  NUMBER(22)     */
    private String accTermsDate    ; /* 이용약관확인일시         DATE(7)        */
    private String substId         ; /* 대리자ID                 VARCHAR2(20)   */
    private String substStartDt    ; /* 대리시작일자             VARCHAR2(10)   */
    private String substEndDt      ; /* 대리종료일자             VARCHAR2(10)   */
    private String createId        ; /* 생성자ID                 VARCHAR2(20)   */
    private String createDate      ; /* 생성일                   DATE(7)        */
    private String updateId        ; /* 수정자ID                 VARCHAR2(20)   */
    private String updateDate      ; /* 수정일                   DATE(7)        */
    private String password        ; /*                          VARCHAR2(100)  */
    private String useYn;
    private String labDeptCd; //연구소 부서코드
    private Integer roleNo; /* 포탈 권한그룹 번호 */
    private String roleGroupNm;

    private String vrtlReqYn; /* 가접수허용여부YN_Y허용 */
    private String safetyYn;  /* 감식관여부*/

    private String message;
    private String userIp;
    private String rootDeptCd;
    private String deptNm;
    private String roleNm;
    private String positonNm;
    private String logMessage;

    private String endUser;

    private List<UserInfoVO> list;


	/**
	 * @return the endUser
	 */
	public String getEndUser() {
		return endUser;
	}
	/**
	 * @param endUser the endUser to set
	 */
	public void setEndUser(String endUser) {
		this.endUser = endUser;
	}
	/**
	 * @return the roleGroupNm
	 */
	public String getRoleGroupNm() {
		return roleGroupNm;
	}
	/**
	 * @param roleGroupNm the roleGroupNm to set
	 */
	public void setRoleGroupNm(String roleGroupNm) {
		this.roleGroupNm = roleGroupNm;
	}
	/**
	 * @return the logMessage
	 */
	public String getLogMessage() {
		return logMessage;
	}
	/**
	 * @param logMessage the logMessage to set
	 */
	public void setLogMessage(String logMessage) {
		this.logMessage = logMessage;
	}
	/**
	 * @return the userCd
	 */
	public long getUserCd() {
		return userCd;
	}
	/**
	 * @param userCd the userCd to set
	 */
	public void setUserCd(long userCd) {
		this.userCd = userCd;
	}
	/**
	 * @return the hdOrgchtJobYn
	 */
	public String getHdOrgchtJobYn() {
		return hdOrgchtJobYn;
	}
	/**
	 * @param hdOrgchtJobYn the hdOrgchtJobYn to set
	 */
	public void setHdOrgchtJobYn(String hdOrgchtJobYn) {
		this.hdOrgchtJobYn = hdOrgchtJobYn;
	}
	/**
	 * @return the userId
	 */
	public String getUserId() {
		return userId;
	}
	/**
	 * @param userId the userId to set
	 */
	public void setUserId(String userId) {
		this.userId = userId;
	}
	/**
	 * @return the labSeYn
	 */
	public String getLabSeYn() {
		return labSeYn;
	}
	/**
	 * @param labSeYn the labSeYn to set
	 */
	public void setLabSeYn(String labSeYn) {
		this.labSeYn = labSeYn;
	}
	/**
	 * @return the userNm
	 */
	public String getUserNm() {
		return userNm;
	}
	/**
	 * @param userNm the userNm to set
	 */
	public void setUserNm(String userNm) {
		this.userNm = userNm;
	}
	/**
	 * @return the brofc
	 */
	public String getBrofc() {
		return brofc;
	}
	/**
	 * @param brofc the brofc to set
	 */
	public void setBrofc(String brofc) {
		this.brofc = brofc;
	}
	/**
	 * @return the deptCd
	 */
	public String getDeptCd() {
		return deptCd;
	}
	/**
	 * @param deptCd the deptCd to set
	 */
	public void setDeptCd(String deptCd) {
		this.deptCd = deptCd;
	}
	/**
	 * @return the positonCd
	 */
	public String getPositonCd() {
		return positonCd;
	}
	/**
	 * @param positonCd the positonCd to set
	 */
	public void setPositonCd(String positonCd) {
		this.positonCd = positonCd;
	}
	/**
	 * @return the roleCd
	 */
	public String getRoleCd() {
		return roleCd;
	}
	/**
	 * @param roleCd the roleCd to set
	 */
	public void setRoleCd(String roleCd) {
		this.roleCd = roleCd;
	}
	/**
	 * @return the userMail
	 */
	public String getUserMail() {
		return userMail;
	}
	/**
	 * @param userMail the userMail to set
	 */
	public void setUserMail(String userMail) {
		this.userMail = userMail;
	}
	/**
	 * @return the officeTel
	 */
	public String getOfficeTel() {
		return officeTel;
	}
	/**
	 * @param officeTel the officeTel to set
	 */
	public void setOfficeTel(String officeTel) {
		this.officeTel = officeTel;
	}
	/**
	 * @return the mobileTel
	 */
	public String getMobileTel() {
		return mobileTel;
	}
	/**
	 * @param mobileTel the mobileTel to set
	 */
	public void setMobileTel(String mobileTel) {
		this.mobileTel = mobileTel;
	}
	/**
	 * @return the sortkey
	 */
	public long getSortkey() {
		return sortkey;
	}
	/**
	 * @param sortkey the sortkey to set
	 */
	public void setSortkey(long sortkey) {
		this.sortkey = sortkey;
	}
	/**
	 * @return the accTermsDate
	 */
	public String getAccTermsDate() {
		return accTermsDate;
	}
	/**
	 * @param accTermsDate the accTermsDate to set
	 */
	public void setAccTermsDate(String accTermsDate) {
		this.accTermsDate = accTermsDate;
	}
	/**
	 * @return the substId
	 */
	public String getSubstId() {
		return substId;
	}
	/**
	 * @param substId the substId to set
	 */
	public void setSubstId(String substId) {
		this.substId = substId;
	}
	/**
	 * @return the substStartDt
	 */
	public String getSubstStartDt() {
		return substStartDt;
	}
	/**
	 * @param substStartDt the substStartDt to set
	 */
	public void setSubstStartDt(String substStartDt) {
		this.substStartDt = substStartDt;
	}
	/**
	 * @return the substEndDt
	 */
	public String getSubstEndDt() {
		return substEndDt;
	}
	/**
	 * @param substEndDt the substEndDt to set
	 */
	public void setSubstEndDt(String substEndDt) {
		this.substEndDt = substEndDt;
	}
	/**
	 * @return the createId
	 */
	public String getCreateId() {
		return createId;
	}
	/**
	 * @param createId the createId to set
	 */
	public void setCreateId(String createId) {
		this.createId = createId;
	}
	/**
	 * @return the createDate
	 */
	public String getCreateDate() {
		return createDate;
	}
	/**
	 * @param createDate the createDate to set
	 */
	public void setCreateDate(String createDate) {
		this.createDate = createDate;
	}
	/**
	 * @return the updateId
	 */
	public String getUpdateId() {
		return updateId;
	}
	/**
	 * @param updateId the updateId to set
	 */
	public void setUpdateId(String updateId) {
		this.updateId = updateId;
	}
	/**
	 * @return the updateDate
	 */
	public String getUpdateDate() {
		return updateDate;
	}
	/**
	 * @param updateDate the updateDate to set
	 */
	public void setUpdateDate(String updateDate) {
		this.updateDate = updateDate;
	}
	/**
	 * @return the password
	 */
	public String getPassword() {
		return password;
	}
	/**
	 * @param password the password to set
	 */
	public void setPassword(String password) {
		this.password = password;
	}
	/**
	 * @return the message
	 */
	public String getMessage() {
		return message;
	}
	/**
	 * @param message the message to set
	 */
	public void setMessage(String message) {
		this.message = message;
	}
	/**
	 * @return the userIp
	 */
	public String getUserIp() {
		return userIp;
	}
	/**
	 * @param userIp the userIp to set
	 */
	public void setUserIp(String userIp) {
		this.userIp = userIp;
	}
	/**
	 * @return the useYn
	 */
	public String getUseYn() {
		return useYn;
	}
	/**
	 * @param useYn the useYn to set
	 */
	public void setUseYn(String useYn) {
		this.useYn = useYn;
	}
	/**
	 * @return the rootDeptCd
	 */
	public String getRootDeptCd() {
		return rootDeptCd;
	}
	/**
	 * @param rootDeptCd the rootDeptCd to set
	 */
	public void setRootDeptCd(String rootDeptCd) {
		this.rootDeptCd = rootDeptCd;
	}
	/**
	 * @return the deptNm
	 */
	public String getDeptNm() {
		return deptNm;
	}
	/**
	 * @param deptNm the deptNm to set
	 */
	public void setDeptNm(String deptNm) {
		this.deptNm = deptNm;
	}
	/**
	 * @return the list
	 */
	public List<UserInfoVO> getList() {
		return list;
	}
	/**
	 * @param list the list to set
	 */
	public void setList(List<UserInfoVO> list) {
		this.list = list;
	}
	/**
	 * @return the userKey
	 */
	public String getUserKey() {
		return userKey;
	}
	/**
	 * @param userKey the userKey to set
	 */
	public void setUserKey(String userKey) {
		this.userKey = userKey;
	}
	/**
	 * @return the labDeptCd
	 */
	public String getLabDeptCd() {
		return labDeptCd;
	}
	/**
	 * @param labDeptCd the labDeptCd to set
	 */
	public void setLabDeptCd(String labDeptCd) {
		this.labDeptCd = labDeptCd;
	}
	/**
	 * @return the roleNm
	 */
	public String getRoleNm() {
		return roleNm;
	}
	/**
	 * @param roleNm the roleNm to set
	 */
	public void setRoleNm(String roleNm) {
		this.roleNm = roleNm;
	}
	/**
	 * @return the roleNo
	 */
	public Integer getRoleNo() {
		return roleNo;
	}
	/**
	 * @param roleNo the roleNo to set
	 */
	public void setRoleNo(Integer roleNo) {
		this.roleNo = roleNo;
	}
	/**
	 * @return the positonNm
	 */
	public String getPositonNm() {
		return positonNm;
	}
	/**
	 * @param positonNm the positonNm to set
	 */
	public void setPositonNm(String positonNm) {
		this.positonNm = positonNm;
	}
	/**
	 * @return the vrtlReqYn
	 */
	public String getVrtlReqYn() {
		return vrtlReqYn;
	}
	/**
	 * @param vrtlReqYn the vrtlReqYn to set
	 */
	public void setVrtlReqYn(String vrtlReqYn) {
		this.vrtlReqYn = vrtlReqYn;
	}
	/**
	 * @return the safetyYn
	 */
	public String getSafetyYn() {
		return safetyYn;
	}
	/**
	 * @param safetyYn the safetyYn to set
	 */
	public void setSafetyYn(String safetyYn) {
		this.safetyYn = safetyYn;
	}

}
