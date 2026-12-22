package iit.hdLims.cm.vo;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;

@JsonIgnoreProperties(ignoreUnknown=true)
public class OrganizationVO extends CodeVO {

	private String rowNo, deptCode, parentCode;
	private String depth;
	private int lv;
	private String deptName;
	private Boolean isFolder, iSBranch;
	private String positionCode, positionName;

	/**
	 * @return the rowNo
	 */
	public String getRowNo() {
		return rowNo;
	}
	/**
	 * @param rowNo the rowNo to set
	 */
	public void setRowNo(String rowNo) {
		this.rowNo = rowNo;
	}
	/**
	 * @return the deptCode
	 */
	public String getDeptCode() {
		return deptCode;
	}
	/**
	 * @param deptCode the deptCode to set
	 */
	public void setDeptCode(String deptCode) {
		this.deptCode = deptCode;
	}
	/**
	 * @return the parentCode
	 */
	public String getParentCode() {
		return parentCode;
	}
	/**
	 * @param parentCode the parentCode to set
	 */
	public void setParentCode(String parentCode) {
		this.parentCode = parentCode;
	}
	/**
	 * @return the depth
	 */
	public String getDepth() {
		return depth;
	}
	/**
	 * @param depth the depth to set
	 */
	public void setDepth(String depth) {
		this.depth = depth;
	}
	/**
	 * @return the lv
	 */
	public int getLv() {
		return lv;
	}
	/**
	 * @param lv the lv to set
	 */
	public void setLv(int lv) {
		this.lv = lv;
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
	 * @return the isFolder
	 */
	public Boolean getIsFolder() {
		return isFolder;
	}
	/**
	 * @param isFolder the isFolder to set
	 */
	public void setIsFolder(Boolean isFolder) {
		this.isFolder = isFolder;
	}
	/**
	 * @return the iSBranch
	 */
	public Boolean getiSBranch() {
		return iSBranch;
	}
	/**
	 * @param iSBranch the iSBranch to set
	 */
	public void setiSBranch(Boolean iSBranch) {
		this.iSBranch = iSBranch;
	}
	/**
	 * @return the positionCode
	 */
	public String getPositionCode() {
		return positionCode;
	}
	/**
	 * @param positionCode the positionCode to set
	 */
	public void setPositionCode(String positionCode) {
		this.positionCode = positionCode;
	}
	/**
	 * @return the positionName
	 */
	public String getPositionName() {
		return positionName;
	}
	/**
	 * @param positionName the positionName to set
	 */
	public void setPositionName(String positionName) {
		this.positionName = positionName;
	}


}
