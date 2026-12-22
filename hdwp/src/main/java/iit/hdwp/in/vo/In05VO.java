package iit.hdwp.in.vo;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;

import iit.hdwp.cm.vo.CommonVO;
/* =========================================================
 *   Table Name    : IN_IMPIS
 *   Description   :
 *   Creation Date :
 *   VO Gen Sql    :
 * ========================================================= */
@JsonIgnoreProperties(ignoreUnknown=true)
public class In05VO extends CommonVO {

    private String ntfcDate            ;
    private String subject             ;
    private String ministry            ;
    private String ministryDeptNm      ;
    private String ministryChrg        ;
    private String content             ;
    private String userNm             ;
    private String datepicker1             ;
    private String datepicker2             ;
    private String datepicker3             ;
    private String datepicker4             ;
    private String alertId             ;
    private String createId            ;
    private String check            ;
    private String checkText            ;
    private String fileId           ;
    private String impisIdx           ;
    private String tempYn           ;
    private String delYn           ;
    private String sessionId           ;
    private String notiYn ;
    private String origin ;
    private String items ;
    private String clause ;
    private String location ;

    private String tagNm;

	/**
	 * @return the ntfcDate
	 */
	public String getNtfcDate() {
		return ntfcDate;
	}
	/**
	 * @param ntfcDate the ntfcDate to set
	 */
	public void setNtfcDate(String ntfcDate) {
		this.ntfcDate = ntfcDate;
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
	 * @return the ministry
	 */
	public String getMinistry() {
		return ministry;
	}
	/**
	 * @param ministry the ministry to set
	 */
	public void setMinistry(String ministry) {
		this.ministry = ministry;
	}
	/**
	 * @return the ministryDeptNm
	 */
	public String getMinistryDeptNm() {
		return ministryDeptNm;
	}
	/**
	 * @param ministryDeptNm the ministryDeptNm to set
>>>>>>> .r241
	 */
	public void setMinistryDeptNm(String ministryDeptNm) {
		this.ministryDeptNm = ministryDeptNm;
	}
	/**
	 * @return the ministryChrg
	 */
	public String getMinistryChrg() {
		return ministryChrg;
	}
	/**
	 * @param ministryChrg the ministryChrg to set
	 */
	public void setMinistryChrg(String ministryChrg) {
		this.ministryChrg = ministryChrg;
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
	 * @return the datepicker3
	 */
	public String getDatepicker3() {
		return datepicker3;
	}
	/**
	 * @param datepicker3 the datepicker3 to set
	 */
	public void setDatepicker3(String datepicker3) {
		this.datepicker3 = datepicker3;
	}
	/**
	 * @return the datepicker4
	 */
	public String getDatepicker4() {
		return datepicker4;
	}
	/**
	 * @param datepicker4 the datepicker4 to set
	 */
	public void setDatepicker4(String datepicker4) {
		this.datepicker4 = datepicker4;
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
	 * @return the impisIdx
	 */
	public String getImpisIdx() {
		return impisIdx;
	}
	/**
	 * @param impisIdx the impisIdx to set
	 */
	public void setImpisIdx(String impisIdx) {
		this.impisIdx = impisIdx;
	}
	/**
	 * @return the tempYn
	 */
	public String getTempYn() {
		return tempYn;
	}
	/**
	 * @param tempYn the tempYn to set
	 */
	public void setTempYn(String tempYn) {
		this.tempYn = tempYn;
	}
	/**
	 * @return the delYn
	 */
	public String getDelYn() {
		return delYn;
	}
	/**
	 * @param delYn the delYn to set
	 */
	public void setDelYn(String delYn) {
		this.delYn = delYn;
	}
	/**
	 * @return the sessionId
	 */
	public String getSessionId() {
		return sessionId;
	}
	/**
	 * @param sessionId the sessionId to set
	 */
	public void setSessionId(String sessionId) {
		this.sessionId = sessionId;
	}
	/**
	 * @return the notiYn
	 */
	public String getNotiYn() {
		return notiYn;
	}
	/**
	 * @param notiYn the notiYn to set
	 */
	public void setNotiYn(String notiYn) {
		this.notiYn = notiYn;
	}
	/**
	 * @return the tagNm
	 */
	public String getTagNm() {
		return tagNm;
	}
	/**
	 * @param tagNm the tagNm to set
	 */
	public void setTagNm(String tagNm) {
		this.tagNm = tagNm;
	}
	/**
	 * @return the origin
	 */
	public String getOrigin() {
		return origin;
	}
	/**
	 * @param origin the origin to set
	 */
	public void setOrigin(String origin) {
		this.origin = origin;
	}
	/**
	 * @return the items
	 */
	public String getItems() {
		return items;
	}
	/**
	 * @param items the items to set
	 */
	public void setItems(String items) {
		this.items = items;
	}
	/**
	 * @return the clause
	 */
	public String getClause() {
		return clause;
	}
	/**
	 * @param clause the clause to set
	 */
	public void setClause(String clause) {
		this.clause = clause;
	}
	/**
	 * @return the location
	 */
	public String getLocation() {
		return location;
	}
	/**
	 * @param location the location to set
	 */
	public void setLocation(String location) {
		this.location = location;
	}


}
