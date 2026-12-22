package iit.hdLims.sm.vo;

import iit.hdLims.cm.vo.CommonVO;

import java.util.List;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
@JsonIgnoreProperties(ignoreUnknown=true)
public class RoleGpMenuVO extends CommonVO {

    private Integer   menuCd       ; /* 메뉴코드                 CHAR(6)        */
    private String roleNo          ; /* 권한그룹번호             VARCHAR2(3)    */
    private String authSelect      ; /* 조회권한                 VARCHAR2(1)    */
    private String authSave        ; /* 등록권한                 VARCHAR2(1)    */

    private List<RoleGpMenuVO> list;
    private List<RoleGpMenuVO> delList;

	/**
	 * @return the menuCd
	 */
	public Integer getMenuCd() {
		return menuCd;
	}
	/**
	 * @param menuCd the menuCd to set
	 */
	public void setMenuCd(Integer menuCd) {
		this.menuCd = menuCd;
	}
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
	 * @return the authSelect
	 */
	public String getAuthSelect() {
		return authSelect;
	}
	/**
	 * @param authSelect the authSelect to set
	 */
	public void setAuthSelect(String authSelect) {
		this.authSelect = authSelect;
	}
	/**
	 * @return the authSave
	 */
	public String getAuthSave() {
		return authSave;
	}
	/**
	 * @param authSave the authSave to set
	 */
	public void setAuthSave(String authSave) {
		this.authSave = authSave;
	}
	/**
	 * @return the list
	 */
	public List<RoleGpMenuVO> getList() {
		return list;
	}
	/**
	 * @param list the list to set
	 */
	public void setList(List<RoleGpMenuVO> list) {
		this.list = list;
	}
	/**
	 * @return the delList
	 */
	public List<RoleGpMenuVO> getDelList() {
		return delList;
	}
	/**
	 * @param delList the delList to set
	 */
	public void setDelList(List<RoleGpMenuVO> delList) {
		this.delList = delList;
	}


}
