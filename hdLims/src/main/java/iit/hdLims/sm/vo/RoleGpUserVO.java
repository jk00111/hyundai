package iit.hdLims.sm.vo;

import iit.hdLims.cm.vo.CommonVO;

import java.util.List;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
@JsonIgnoreProperties(ignoreUnknown=true)
public class RoleGpUserVO extends CommonVO {

    private String roleNo          ; /* 권한그룹번호             VARCHAR2(3)    */
    private Integer   userCd       ; /* 사용자코드               NUMBER(22)     */
    private String userId;
    private String userNm;
    private String roleGroupNm;

    private List<RoleGpUserVO> list;
    private List<RoleGpUserVO> delList;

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
	 * @return the list
	 */
	public List<RoleGpUserVO> getList() {
		return list;
	}
	/**
	 * @param list the list to set
	 */
	public void setList(List<RoleGpUserVO> list) {
		this.list = list;
	}
	/**
	 * @return the delList
	 */
	public List<RoleGpUserVO> getDelList() {
		return delList;
	}
	/**
	 * @param delList the delList to set
	 */
	public void setDelList(List<RoleGpUserVO> delList) {
		this.delList = delList;
	}



}
