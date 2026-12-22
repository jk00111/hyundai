package iit.hdLims.cm.vo;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;

@JsonIgnoreProperties(ignoreUnknown=true)
public class Cm04VO {
    private String deptLv2       ; 
    private String deptLv2Code       ;
    private String deptCd       ;
    private String deptName       ;
    private String userId       ;
    private String userNm       ;
    private String deptName2       ;
    
    
	/**
	 * @return the deptName2
	 */
	public String getDeptName2() {
		return deptName2;
	}
	/**
	 * @param deptName2 the deptName2 to set
	 */
	public void setDeptName2(String deptName2) {
		this.deptName2 = deptName2;
	}
	/**
	 * @return the deptLv2
	 */
	public String getDeptLv2() {
		return deptLv2;
	}
	/**
	 * @param deptLv2 the deptLv2 to set
	 */
	public void setDeptLv2(String deptLv2) {
		this.deptLv2 = deptLv2;
	}
	/**
	 * @return the deptLv2Code
	 */
	public String getDeptLv2Code() {
		return deptLv2Code;
	}
	/**
	 * @param deptLv2Code the deptLv2Code to set
	 */
	public void setDeptLv2Code(String deptLv2Code) {
		this.deptLv2Code = deptLv2Code;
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
	 * @return the deptName
	 */
	public String getDeptName() {
		return deptName;
	}
	/**
	 * @param deptName the deptName to set
	 */
	public void setDeptName(String deptName) {
		this.deptName = deptName;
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
    
    
   
}
