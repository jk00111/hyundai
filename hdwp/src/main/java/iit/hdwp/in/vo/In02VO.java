package iit.hdwp.in.vo;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;

import iit.hdwp.cm.vo.CommonVO;

/* =========================================================
 *   Table Name    : IN_LAWORD
 *   Description   :
 *   Creation Date :
 *   VO Gen Sql    :
 * ========================================================= */
@JsonIgnoreProperties(ignoreUnknown=true)
public class In02VO extends CommonVO {

	private String subject   ;
	private String keyword   ;
	private String[] keywords;
	private String lawSe   ;
	private String lawNm   ;
	private String ntfcNo   ;
	private String ntfcDate   ;
	private String popBeginDate   ;
	private String popEndDate   ;
	private String ministry   ;
	private String ministryDeptNm   ;
	private String ministryChrg   ;
	private String popYn   ;
	private String createId   ;
	private String lgrfSe   ;
	private String lgrfNm   ;
	private String lgrfReason   ;
	private String content   ;
	private String fileId   ;
	private String check   ;
	private String checkText   ;
	private String createDate   ;
	private String createDate1   ;
	private String createDate2   ;
	private String ntfcDate1   ;
	private String ntfcDate2   ;
	private String key   ;
	private String lawSe1   ;
	private String lawSe2   ;
	private String lawSe3   ;
	private String lawSe4   ;
	private String lawInfoIdx   ;
	private String userNm   ;
	private String alertId  ;
	private String smsId  ;
	private String sessionId  ;
	private String notiYn  ;
	private String tagNm;
	private String tempYn;
	private String exeDate,exeDate1,exeDate2,exeDate3,exeDate4,exeDate5;
	private String etc1,etc2,etc3,etc4,etc5;
	private String cal1,cal2,cal3,cal4,cal5;


	/**
	 * @return the lawNm
	 */
	public String getLawNm() {
		return lawNm;
	}
	/**
	 * @param lawNm the lawNm to set
	 */
	public void setLawNm(String lawNm) {
		this.lawNm = lawNm;
	}
	/**
	 * @return the lgrfNm
	 */
	public String getLgrfNm() {
		return lgrfNm;
	}
	/**
	 * @param lgrfNm the lgrfNm to set
	 */
	public void setLgrfNm(String lgrfNm) {
		this.lgrfNm = lgrfNm;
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
	 * @return the keyword
	 */
	public String getKeyword() {
		return keyword;
	}
	/**
	 * @param keyword the keyword to set
	 */
	public void setKeyword(String keyword) {
		this.keyword = keyword;
	}
	/**
	 * @return the lawSe
	 */
	public String getLawSe() {
		return lawSe;
	}
	/**
	 * @param lawSe the lawSe to set
	 */
	public void setLawSe(String lawSe) {
		this.lawSe = lawSe;
	}
	/**
	 * @return the ntfcNo
	 */
	public String getNtfcNo() {
		return ntfcNo;
	}
	/**
	 * @param ntfcNo the ntfcNo to set
	 */
	public void setNtfcNo(String ntfcNo) {
		this.ntfcNo = ntfcNo;
	}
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
	 * @return the popBeginDate
	 */
	public String getPopBeginDate() {
		return popBeginDate;
	}
	/**
	 * @param popBeginDate the popBeginDate to set
	 */
	public void setPopBeginDate(String popBeginDate) {
		this.popBeginDate = popBeginDate;
	}
	/**
	 * @return the popEndDate
	 */
	public String getPopEndDate() {
		return popEndDate;
	}
	/**
	 * @param popEndDate the popEndDate to set
	 */
	public void setPopEndDate(String popEndDate) {
		this.popEndDate = popEndDate;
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
	 * @return the popYn
	 */
	public String getPopYn() {
		return popYn;
	}
	/**
	 * @param popYn the popYn to set
	 */
	public void setPopYn(String popYn) {
		this.popYn = popYn;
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
	 * @return the lgrfSe
	 */
	public String getLgrfSe() {
		return lgrfSe;
	}
	/**
	 * @param lgrfSe the lgrfSe to set
	 */
	public void setLgrfSe(String lgrfSe) {
		this.lgrfSe = lgrfSe;
	}
	/**
	 * @return the lgrfReason
	 */
	public String getLgrfReason() {
		return lgrfReason;
	}
	/**
	 * @param lgrfReason the lgrfReason to set
	 */
	public void setLgrfReason(String lgrfReason) {
		this.lgrfReason = lgrfReason;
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
	 * @return the createDate1
	 */
	public String getCreateDate1() {
		return createDate1;
	}
	/**
	 * @param createDate1 the createDate1 to set
	 */
	public void setCreateDate1(String createDate1) {
		this.createDate1 = createDate1;
	}
	/**
	 * @return the createDate2
	 */
	public String getCreateDate2() {
		return createDate2;
	}
	/**
	 * @param createDate2 the createDate2 to set
	 */
	public void setCreateDate2(String createDate2) {
		this.createDate2 = createDate2;
	}
	/**
	 * @return the ntfcDate1
	 */
	public String getNtfcDate1() {
		return ntfcDate1;
	}
	/**
	 * @param ntfcDate1 the ntfcDate1 to set
	 */
	public void setNtfcDate1(String ntfcDate1) {
		this.ntfcDate1 = ntfcDate1;
	}
	/**
	 * @return the ntfcDate2
	 */
	public String getNtfcDate2() {
		return ntfcDate2;
	}
	/**
	 * @param ntfcDate2 the ntfcDate2 to set
	 */
	public void setNtfcDate2(String ntfcDate2) {
		this.ntfcDate2 = ntfcDate2;
	}
	/**
	 * @return the key
	 */
	public String getKey() {
		return key;
	}
	/**
	 * @param key the key to set
	 */
	public void setKey(String key) {
		this.key = key;
	}
	/**
	 * @return the lawSe1
	 */
	public String getLawSe1() {
		return lawSe1;
	}
	/**
	 * @param lawSe1 the lawSe1 to set
	 */
	public void setLawSe1(String lawSe1) {
		this.lawSe1 = lawSe1;
	}
	/**
	 * @return the lawSe2
	 */
	public String getLawSe2() {
		return lawSe2;
	}
	/**
	 * @param lawSe2 the lawSe2 to set
	 */
	public void setLawSe2(String lawSe2) {
		this.lawSe2 = lawSe2;
	}
	/**
	 * @return the lawSe3
	 */
	public String getLawSe3() {
		return lawSe3;
	}
	/**
	 * @param lawSe3 the lawSe3 to set
	 */
	public void setLawSe3(String lawSe3) {
		this.lawSe3 = lawSe3;
	}
	/**
	 * @return the lawSe4
	 */
	public String getLawSe4() {
		return lawSe4;
	}
	/**
	 * @param lawSe4 the lawSe4 to set
	 */
	public void setLawSe4(String lawSe4) {
		this.lawSe4 = lawSe4;
	}
	/**
	 * @return the lawInfoIdx
	 */
	public String getLawInfoIdx() {
		return lawInfoIdx;
	}
	/**
	 * @param lawInfoIdx the lawInfoIdx to set
	 */
	public void setLawInfoIdx(String lawInfoIdx) {
		this.lawInfoIdx = lawInfoIdx;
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
	 * @return the smsId
	 */
	public String getSmsId() {
		return smsId;
	}
	/**
	 * @param smsId the smsId to set
	 */
	public void setSmsId(String smsId) {
		this.smsId = smsId;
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
	 * @return the keywords
	 */
	public String[] getKeywords() {
		return keywords;
	}
	/**
	 * @param keywords the keywords to set
	 */
	public void setKeywords(String[] keywords) {
		this.keywords = keywords;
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
	 * @return the exeDate
	 */
	public String getExeDate() {
		return exeDate;
	}
	/**
	 * @param exeDate the exeDate to set
	 */
	public void setExeDate(String exeDate) {
		this.exeDate = exeDate;
	}
	/**
	 * @return the exeDate1
	 */
	public String getExeDate1() {
		return exeDate1;
	}
	/**
	 * @param exeDate1 the exeDate1 to set
	 */
	public void setExeDate1(String exeDate1) {
		this.exeDate1 = exeDate1;
	}
	/**
	 * @return the exeDate2
	 */
	public String getExeDate2() {
		return exeDate2;
	}
	/**
	 * @param exeDate2 the exeDate2 to set
	 */
	public void setExeDate2(String exeDate2) {
		this.exeDate2 = exeDate2;
	}
	/**
	 * @return the exeDate3
	 */
	public String getExeDate3() {
		return exeDate3;
	}
	/**
	 * @param exeDate3 the exeDate3 to set
	 */
	public void setExeDate3(String exeDate3) {
		this.exeDate3 = exeDate3;
	}
	/**
	 * @return the exeDate4
	 */
	public String getExeDate4() {
		return exeDate4;
	}
	/**
	 * @param exeDate4 the exeDate4 to set
	 */
	public void setExeDate4(String exeDate4) {
		this.exeDate4 = exeDate4;
	}
	/**
	 * @return the exeDate5
	 */
	public String getExeDate5() {
		return exeDate5;
	}
	/**
	 * @param exeDate5 the exeDate5 to set
	 */
	public void setExeDate5(String exeDate5) {
		this.exeDate5 = exeDate5;
	}
	/**
	 * @return the etc1
	 */
	public String getEtc1() {
		return etc1;
	}
	/**
	 * @param etc1 the etc1 to set
	 */
	public void setEtc1(String etc1) {
		this.etc1 = etc1;
	}
	/**
	 * @return the etc2
	 */
	public String getEtc2() {
		return etc2;
	}
	/**
	 * @param etc2 the etc2 to set
	 */
	public void setEtc2(String etc2) {
		this.etc2 = etc2;
	}
	/**
	 * @return the etc3
	 */
	public String getEtc3() {
		return etc3;
	}
	/**
	 * @param etc3 the etc3 to set
	 */
	public void setEtc3(String etc3) {
		this.etc3 = etc3;
	}
	/**
	 * @return the etc4
	 */
	public String getEtc4() {
		return etc4;
	}
	/**
	 * @param etc4 the etc4 to set
	 */
	public void setEtc4(String etc4) {
		this.etc4 = etc4;
	}
	/**
	 * @return the etc5
	 */
	public String getEtc5() {
		return etc5;
	}
	/**
	 * @param etc5 the etc5 to set
	 */
	public void setEtc5(String etc5) {
		this.etc5 = etc5;
	}
	/**
	 * @return the cal1
	 */
	public String getCal1() {
		return cal1;
	}
	/**
	 * @param cal1 the cal1 to set
	 */
	public void setCal1(String cal1) {
		this.cal1 = cal1;
	}
	/**
	 * @return the cal2
	 */
	public String getCal2() {
		return cal2;
	}
	/**
	 * @param cal2 the cal2 to set
	 */
	public void setCal2(String cal2) {
		this.cal2 = cal2;
	}
	/**
	 * @return the cal3
	 */
	public String getCal3() {
		return cal3;
	}
	/**
	 * @param cal3 the cal3 to set
	 */
	public void setCal3(String cal3) {
		this.cal3 = cal3;
	}
	/**
	 * @return the cal4
	 */
	public String getCal4() {
		return cal4;
	}
	/**
	 * @param cal4 the cal4 to set
	 */
	public void setCal4(String cal4) {
		this.cal4 = cal4;
	}
	/**
	 * @return the cal5
	 */
	public String getCal5() {
		return cal5;
	}
	/**
	 * @param cal5 the cal5 to set
	 */
	public void setCal5(String cal5) {
		this.cal5 = cal5;
	}






}