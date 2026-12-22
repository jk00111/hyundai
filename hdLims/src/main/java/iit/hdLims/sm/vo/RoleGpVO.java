package iit.hdLims.sm.vo;

import iit.hdLims.cm.vo.CommonVO;

import java.util.List;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
@JsonIgnoreProperties(ignoreUnknown=true)
public class RoleGpVO extends CommonVO {
    private String roleNo          ; /* 권한그룹번호             VARCHAR2(3)    */
    private String roleGroupNm     ; /* 권한그룹명               VARCHAR2(100)  */
    private String roleDesc        ; /* 권한설명                 VARCHAR2(100)  */
    private Integer   dispOrder    ; /* 정렬순서                 NUMBER(22)     */
    private String   useFlag      ; /* 사용여부                 CHAR(1)        */

    private List<RoleGpVO> list;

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
	 * @return the roleDesc
	 */
	public String getRoleDesc() {
		return roleDesc;
	}
	/**
	 * @param roleDesc the roleDesc to set
	 */
	public void setRoleDesc(String roleDesc) {
		this.roleDesc = roleDesc;
	}
	/**
	 * @return the dispOrder
	 */
	public Integer getDispOrder() {
		return dispOrder;
	}
	/**
	 * @param dispOrder the dispOrder to set
	 */
	public void setDispOrder(Integer dispOrder) {
		this.dispOrder = dispOrder;
	}
	/**
	 * @return the useFlag
	 */
	public String getUseFlag() {
		return useFlag;
	}
	/**
	 * @param useFlag the useFlag to set
	 */
	public void setUseFlag(String useFlag) {
		this.useFlag = useFlag;
	}
	/**
	 * @return the list
	 */
	public List<RoleGpVO> getList() {
		return list;
	}
	/**
	 * @param list the list to set
	 */
	public void setList(List<RoleGpVO> list) {
		this.list = list;
	}
}
