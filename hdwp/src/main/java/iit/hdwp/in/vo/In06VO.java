package iit.hdwp.in.vo;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;

import iit.hdwp.cm.vo.CommonVO;

/* =========================================================
 *   Table Name    : IN_MNG_GUDL
 *   Description   :
 *   Creation Date :
 *   VO Gen Sql    :
 * ========================================================= */
@JsonIgnoreProperties(ignoreUnknown=true)
public class In06VO extends CommonVO {
	private String mngGudlIdx;
	private String subject ;
	private String content;
	private String fileId ;
	private String openYn;
	private String createId;
	private String createDate;
	private String datepicker1;
	private String datepicker2;
	private String check;
	private String checkText;
	private String alertId;
	private String apprId;
	private String userNm;
	private String labSeYn;
	private String subjectCss;

	/**
	 * @return the subjectCss
	 */
	public String getSubjectCss() {
		return subjectCss;
	}
	/**
	 * @param subjectCss the subjectCss to set
	 */
	public void setSubjectCss(String subjectCss) {
		this.subjectCss = subjectCss;
	}
	/**
	 * @return the mngGudlIdx
	 */
	public String getMngGudlIdx() {
		return mngGudlIdx;
	}
	/**
	 * @param mngGudlIdx the mngGudlIdx to set
	 */
	public void setMngGudlIdx(String mngGudlIdx) {
		this.mngGudlIdx = mngGudlIdx;
	}
	/**
	 * @return the openYn
	 */
	public String getOpenYn() {
		return openYn;
	}
	/**
	 * @param openYn the openYn to set
	 */
	public void setOpenYn(String openYn) {
		this.openYn = openYn;
	}
	/**
	 * @return the subject
	 */
	public String getSubject() {
		return subject;
	}
	/**
	 * @param subject the subject to set
	 */
	public void setSubject(String subject) {
		this.subject = subject;
	}
	/**
	 * @return the content
	 */
	public String getContent() {
		return content;
	}
	/**
	 * @param content the content to set
	 */
	public void setContent(String content) {
		this.content = content;
	}
	/**
	 * @return the fileId
	 */
	public String getFileId() {
		return fileId;
	}
	/**
	 * @param fileId the fileId to set
	 */
	public void setFileId(String fileId) {
		this.fileId = fileId;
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
	 * @return the datepicker1
	 */
	public String getDatepicker1() {
		return datepicker1;
	}
	/**
	 * @param datepicker1 the datepicker1 to set
	 */
	public void setDatepicker1(String datepicker1) {
		this.datepicker1 = datepicker1;
	}
	/**
	 * @return the datepicker2
	 */
	public String getDatepicker2() {
		return datepicker2;
	}
	/**
	 * @param datepicker2 the datepicker2 to set
	 */
	public void setDatepicker2(String datepicker2) {
		this.datepicker2 = datepicker2;
	}
	/**
	 * @return the check
	 */
	public String getCheck() {
		return check;
	}
	/**
	 * @param check the check to set
	 */
	public void setCheck(String check) {
		this.check = check;
	}
	/**
	 * @return the checkText
	 */
	public String getCheckText() {
		return checkText;
	}
	/**
	 * @param checkText the checkText to set
	 */
	public void setCheckText(String checkText) {
		this.checkText = checkText;
	}
	/**
	 * @return the alertId
	 */
	public String getAlertId() {
		return alertId;
	}
	/**
	 * @param alertId the alertId to set
	 */
	public void setAlertId(String alertId) {
		this.alertId = alertId;
	}
	/**
	 * @return the apprId
	 */
	public String getApprId() {
		return apprId;
	}
	/**
	 * @param apprId the apprId to set
	 */
	public void setApprId(String apprId) {
		this.apprId = apprId;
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


}