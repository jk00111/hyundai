package iit.hdLims.ar.vo;

import iit.hdLims.cm.vo.CommonVO;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;

/*
 * 분석의견
 * */
@JsonIgnoreProperties(ignoreUnknown=true)
public class ArReqCmtVO extends CommonVO {

    private String reqNo           ; /* 의뢰번호                 VARCHAR2(9)    */
    private String chrgCmt         ; /* 코멘트_담당              VARCHAR2(1000) */
    private String qultCmt         ; /* 코멘트_품책              VARCHAR2(1000) */
    private String chifCmt         ; /* 코멘트_연구소장          VARCHAR2(1000) */
    private String managtCmt       ; /* 조치사항                 VARCHAR2(1000) */
    private String chrgDate        ; /* 코멘트_담당_작성일시     DATE(7)        */
    private String qultDate        ; /* 코멘트_품책_작성일시     DATE(7)        */
    private String chifCmtDate     ; /* 코멘트_연구소장_작성일시 DATE(7)        */
    private String managtDate      ; /* 조치사항_작성일시        DATE(7)        */
    private String chrgId          ; /* 코멘트_담당_작성자ID     VARCHAR2(20)   */
    private String qultId          ; /* 코멘트_품책_작성자ID     VARCHAR2(20)   */
    private String managtId        ; /* 조치사항_작성자ID        VARCHAR2(20)   */
    private String chifId          ; /* 코멘트_연구소장_작성자ID VARCHAR2(20)   */
    private String rsfcSe;

        /* 코멘트 분류 취합:1, 최종승인(품책):2, 최종승인(소장):3, 웹포탈분석결과조회:4, 반려:5, 단순조회:6 */
    private String cmtSe;
    private Integer apprId;
    private Integer apprNo; //last-1:품책, last:소장
    private Integer apprSeq;
    private String apprDtlCount;
    private String reqJdg;
	/**
	 * @return the rsfcSe
	 */
	public String getRsfcSe() {
		return rsfcSe;
	}
	/**
	 * @param rsfcSe the rsfcSe to set
	 */
	public void setRsfcSe(String rsfcSe) {
		this.rsfcSe = rsfcSe;
	}
	/**
	 * @return the reqJdg
	 */
	public String getReqJdg() {
		return reqJdg;
	}
	/**
	 * @param reqJdg the reqJdg to set
	 */
	public void setReqJdg(String reqJdg) {
		this.reqJdg = reqJdg;
	}
	/**
	 * @return the apprDtlCount
	 */
	public String getApprDtlCount() {
		return apprDtlCount;
	}
	/**
	 * @param apprDtlCount the apprDtlCount to set
	 */
	public void setApprDtlCount(String apprDtlCount) {
		this.apprDtlCount = apprDtlCount;
	}
	/**
	 * @return the reqNo
	 */
	public String getReqNo() {
		return reqNo;
	}
	/**
	 * @param reqNo the reqNo to set
	 */
	public void setReqNo(String reqNo) {
		this.reqNo = reqNo;
	}
	/**
	 * @return the chrgCmt
	 */
	public String getChrgCmt() {
		return chrgCmt;
	}
	/**
	 * @param chrgCmt the chrgCmt to set
	 */
	public void setChrgCmt(String chrgCmt) {
		this.chrgCmt = chrgCmt;
	}
	/**
	 * @return the qultCmt
	 */
	public String getQultCmt() {
		return qultCmt;
	}
	/**
	 * @param qultCmt the qultCmt to set
	 */
	public void setQultCmt(String qultCmt) {
		this.qultCmt = qultCmt;
	}
	/**
	 * @return the chifCmt
	 */
	public String getChifCmt() {
		return chifCmt;
	}
	/**
	 * @param chifCmt the chifCmt to set
	 */
	public void setChifCmt(String chifCmt) {
		this.chifCmt = chifCmt;
	}
	/**
	 * @return the managtCmt
	 */
	public String getManagtCmt() {
		return managtCmt;
	}
	/**
	 * @param managtCmt the managtCmt to set
	 */
	public void setManagtCmt(String managtCmt) {
		this.managtCmt = managtCmt;
	}
	/**
	 * @return the chrgDate
	 */
	public String getChrgDate() {
		return chrgDate;
	}
	/**
	 * @param chrgDate the chrgDate to set
	 */
	public void setChrgDate(String chrgDate) {
		this.chrgDate = chrgDate;
	}
	/**
	 * @return the qultDate
	 */
	public String getQultDate() {
		return qultDate;
	}
	/**
	 * @param qultDate the qultDate to set
	 */
	public void setQultDate(String qultDate) {
		this.qultDate = qultDate;
	}
	/**
	 * @return the chifCmtDate
	 */
	public String getChifCmtDate() {
		return chifCmtDate;
	}
	/**
	 * @param chifCmtDate the chifCmtDate to set
	 */
	public void setChifCmtDate(String chifCmtDate) {
		this.chifCmtDate = chifCmtDate;
	}
	/**
	 * @return the managtDate
	 */
	public String getManagtDate() {
		return managtDate;
	}
	/**
	 * @param managtDate the managtDate to set
	 */
	public void setManagtDate(String managtDate) {
		this.managtDate = managtDate;
	}
	/**
	 * @return the chrgId
	 */
	public String getChrgId() {
		return chrgId;
	}
	/**
	 * @param chrgId the chrgId to set
	 */
	public void setChrgId(String chrgId) {
		this.chrgId = chrgId;
	}
	/**
	 * @return the qultId
	 */
	public String getQultId() {
		return qultId;
	}
	/**
	 * @param qultId the qultId to set
	 */
	public void setQultId(String qultId) {
		this.qultId = qultId;
	}
	/**
	 * @return the managtId
	 */
	public String getManagtId() {
		return managtId;
	}
	/**
	 * @param managtId the managtId to set
	 */
	public void setManagtId(String managtId) {
		this.managtId = managtId;
	}
	/**
	 * @return the chifId
	 */
	public String getChifId() {
		return chifId;
	}
	/**
	 * @param chifId the chifId to set
	 */
	public void setChifId(String chifId) {
		this.chifId = chifId;
	}
	/**
	 * @return the cmtSe
	 */
	public String getCmtSe() {
		return cmtSe;
	}
	/**
	 * @param cmtSe the cmtSe to set
	 */
	public void setCmtSe(String cmtSe) {
		this.cmtSe = cmtSe;
	}
	/**
	 * @return the apprNo
	 */
	public Integer getApprNo() {
		return apprNo;
	}
	/**
	 * @param apprNo the apprNo to set
	 */
	public void setApprNo(Integer apprNo) {
		this.apprNo = apprNo;
	}
	/**
	 * @return the apprId
	 */
	public Integer getApprId() {
		return apprId;
	}
	/**
	 * @param apprId the apprId to set
	 */
	public void setApprId(Integer apprId) {
		this.apprId = apprId;
	}
	/**
	 * @return the apprSeq
	 */
	public Integer getApprSeq() {
		return apprSeq;
	}
	/**
	 * @param apprSeq the apprSeq to set
	 */
	public void setApprSeq(Integer apprSeq) {
		this.apprSeq = apprSeq;
	}

}
