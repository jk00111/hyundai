package iit.hdwp.cm.vo;

import java.util.List;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;

@JsonIgnoreProperties(ignoreUnknown=true)
public class Cm07VO extends CodeVO {

	private String rowNo, deptCode, parentCode;
	private String depth;
	private int lv;
	private String deptName;
	private Boolean isFolder, iSBranch;
	private String positionCode, positionName;
	private String deptMstNm, deptMstCd;
	private List<Cm07VO> gridList;

	//Group
	private String alertMstCd, alertMstNm;

	//Alert
	private String linkUrl, alertSe, alertCl;

	//알림일자, 확인일자
	private String alertDt, confmDt;

	private String saveType;
	/**
	 * @return the deptMstNm
	 */
	public String getDeptMstNm() {
		return deptMstNm;
	}
	/**
	 * @param deptMstNm the deptMstNm to set
	 */
	public void setDeptMstNm(String deptMstNm) {
		this.deptMstNm = deptMstNm;
	}
	/**
	 * @return the deptMstCd
	 */
	public String getDeptMstCd() {
		return deptMstCd;
	}
	/**
	 * @param deptMstCd the deptMstCd to set
	 */
	public void setDeptMstCd(String deptMstCd) {
		this.deptMstCd = deptMstCd;
	}
	/**
	 * @return the alertDt
	 */
	public String getAlertDt() {
		return alertDt;
	}
	/**
	 * @param alertDt the alertDt to set
	 */
	public void setAlertDt(String alertDt) {
		this.alertDt = alertDt;
	}
	/**
	 * @return the confmDt
	 */
	public String getConfmDt() {
		return confmDt;
	}
	/**
	 * @param confmDt the confmDt to set
	 */
	public void setConfmDt(String confmDt) {
		this.confmDt = confmDt;
	}
	/**
	 * @return the saveType
	 */
	public String getSaveType() {
		return saveType;
	}
	/**
	 * @param saveType the saveType to set
	 */
	public void setSaveType(String saveType) {
		this.saveType = saveType;
	}
	/**
	 * @return the alertCl
	 */
	public String getAlertCl() {
		return alertCl;
	}
	/**
	 * @param alertCl the alertCl to set
	 */
	public void setAlertCl(String alertCl) {
		this.alertCl = alertCl;
	}
	/**
	 * @return the alertSe
	 */
	public String getAlertSe() {
		return alertSe;
	}
	/**
	 * @param alertSe the alertSe to set
	 */
	public void setAlertSe(String alertSe) {
		this.alertSe = alertSe;
	}
	/**
	 * @return the linkUrl
	 */
	public String getLinkUrl() {
		return linkUrl;
	}
	/**
	 * @param linkUrl the linkUrl to set
	 */
	public void setLinkUrl(String linkUrl) {
		this.linkUrl = linkUrl;
	}
	/**
	 * @return the alertMstCd
	 */
	public String getAlertMstCd() {
		return alertMstCd;
	}
	/**
	 * @param alertMstCd the alertMstCd to set
	 */
	public void setAlertMstCd(String alertMstCd) {
		this.alertMstCd = alertMstCd;
	}
	/**
	 * @return the alertMstNm
	 */
	public String getAlertMstNm() {
		return alertMstNm;
	}
	/**
	 * @param alertMstNm the alertMstNm to set
	 */
	public void setAlertMstNm(String alertMstNm) {
		this.alertMstNm = alertMstNm;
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
	/**
	 * @return the gridList
	 */
	public List<Cm07VO> getGridList() {
		return gridList;
	}
	/**
	 * @param gridList the gridList to set
	 */
	public void setGridList(List<Cm07VO> gridList) {
		this.gridList = gridList;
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
}