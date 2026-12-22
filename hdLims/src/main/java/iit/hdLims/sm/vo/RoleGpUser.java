package iit.hdLims.sm.vo;

import iit.hdLims.cm.vo.CommonVO;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
@JsonIgnoreProperties(ignoreUnknown=true)
public class RoleGpUser extends CommonVO {

    private String roleNo          ; /* 권한그룹번호             VARCHAR2(3)    */
    private Integer   userCd       ; /* 사용자코드               NUMBER(22)     */

    /**
	 * @return the roleNo
	 */
	public String getRoleNo() {
		return roleNo;
	}
	/**
	 * @param roleNo the roleNo to set
	 */
	public void setRoleNo(String roleNo) {
		this.roleNo = roleNo;
	}
	/**
	 * @return the userCd
	 */
	public Integer getUserCd() {
		return userCd;
	}
	/**
	 * @param userCd the userCd to set
	 */
	public void setUserCd(Integer userCd) {
		this.userCd = userCd;
	}


}
