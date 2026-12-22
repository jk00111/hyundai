package iit.hdwp.ra.vo;

import java.util.List;

import iit.hdwp.cm.vo.CommonVO;


/* =========================================================
 *   Table Name    : AV_VRTL_SAMPLE
 *   Description   :
 *   Creation Date :
 *   VO Gen Sql    :..
 * ========================================================= */
public class Ra02VO extends CommonVO {

	private String vrtlReqSampleSeq   ;
	private String sampleNm   ;
	private String reqTitle   ;
	private String vrtlReqIdx   ;
	private String prdlstNm   ;
	private String sampleQy   ;
	private String packDt   ;
	private String pItemMnftNo   ;
	private String sampleRm   ;
	private String entpNm ;
	private String entpChrg ;
	private String entpChrgTel ;
	private String reqObjSe ;
	private String entpCeo ;
	private String entpTel ;
	private String entpFax ;
	private String entpReqNo ;
	private String reqDt ;
	private String entpAddr ;
	private String spclCmt ;
	private String datepicker1 ;
	private String datepicker2 ;
	private String reqNo ;
	private String vrtlState ;
	private String reqUserId ;
	private String reqDeptCd ;
	private String prdlstCd   ;
	private String shlifeDt   ;
	private String entpRegNo   ;
	private String sessionId   ;
	private String fileId   ;
	private String fileIdChk;
	private String smpNo   ;
	private String wisCd		;

	private List<Ra02VO> addGridData 	;
	private List<Ra02VO> updateGridData 	;
	private List<Ra02VO> delGridData 	;
	private List<Ra02VO> addGridDataInsert 	;


	/**
	 * @return the wisCd
	 */
	public String getWisCd() {
		return wisCd;
	}
	/**
	 * @param wisCd the wisCd to set
	 */
	public void setWisCd(String wisCd) {
		this.wisCd = wisCd;
	}
	/**
	 * @return the fileIdChk
	 */
	public String getFileIdChk() {
		return fileIdChk;
	}
	/**
	 * @param fileIdChk the fileIdChk to set
	 */
	public void setFileIdChk(String fileIdChk) {
		this.fileIdChk = fileIdChk;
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
	 * @return the entpNm
	 */
	public String getEntpNm() {
		return entpNm;
	}
	/**
	 * @param entpNm the entpNm to set
	 */
	public void setEntpNm(String entpNm) {
		this.entpNm = entpNm;
	}
	/**
	 * @return the entpChrg
	 */
	public String getEntpChrg() {
		return entpChrg;
	}
	/**
	 * @param entpChrg the entpChrg to set
	 */
	public void setEntpChrg(String entpChrg) {
		this.entpChrg = entpChrg;
	}
	/**
	 * @return the entpChrgTel
	 */
	public String getEntpChrgTel() {
		return entpChrgTel;
	}
	/**
	 * @param entpChrgTel the entpChrgTel to set
	 */
	public void setEntpChrgTel(String entpChrgTel) {
		this.entpChrgTel = entpChrgTel;
	}
	/**
	 * @return the reqObjSe
	 */
	public String getReqObjSe() {
		return reqObjSe;
	}
	/**
	 * @param reqObjSe the reqObjSe to set
	 */
	public void setReqObjSe(String reqObjSe) {
		this.reqObjSe = reqObjSe;
	}
	/**
	 * @return the entpCeo
	 */
	public String getEntpCeo() {
		return entpCeo;
	}
	/**
	 * @param entpCeo the entpCeo to set
	 */
	public void setEntpCeo(String entpCeo) {
		this.entpCeo = entpCeo;
	}
	/**
	 * @return the entpTel
	 */
	public String getEntpTel() {
		return entpTel;
	}
	/**
	 * @param entpTel the entpTel to set
	 */
	public void setEntpTel(String entpTel) {
		this.entpTel = entpTel;
	}
	/**
	 * @return the entpFax
	 */
	public String getEntpFax() {
		return entpFax;
	}
	/**
	 * @param entpFax the entpFax to set
	 */
	public void setEntpFax(String entpFax) {
		this.entpFax = entpFax;
	}
	/**
	 * @return the entpReqNo
	 */
	public String getEntpReqNo() {
		return entpReqNo;
	}
	/**
	 * @param entpReqNo the entpReqNo to set
	 */
	public void setEntpReqNo(String entpReqNo) {
		this.entpReqNo = entpReqNo;
	}
	/**
	 * @return the reqDt
	 */
	public String getReqDt() {
		return reqDt;
	}
	/**
	 * @param reqDt the reqDt to set
	 */
	public void setReqDt(String reqDt) {
		this.reqDt = reqDt;
	}
	/**
	 * @return the entpAddr
	 */
	public String getEntpAddr() {
		return entpAddr;
	}
	/**
	 * @param entpAddr the entpAddr to set
	 */
	public void setEntpAddr(String entpAddr) {
		this.entpAddr = entpAddr;
	}
	/**
	 * @return the spclCmt
	 */
	public String getSpclCmt() {
		return spclCmt;
	}
	/**
	 * @param spclCmt the spclCmt to set
	 */
	public void setSpclCmt(String spclCmt) {
		this.spclCmt = spclCmt;
	}
	/**
	 * @return the prdlstNm
	 */
	public String getPrdlstNm() {
		return prdlstNm;
	}
	/**
	 * @param prdlstNm the prdlstNm to set
	 */
	public void setPrdlstNm(String prdlstNm) {
		this.prdlstNm = prdlstNm;
	}
	/**
	 * @return the sampleQy
	 */
	public String getSampleQy() {
		return sampleQy;
	}
	/**
	 * @param sampleQy the sampleQy to set
	 */
	public void setSampleQy(String sampleQy) {
		this.sampleQy = sampleQy;
	}
	/**
	 * @return the packDt
	 */
	public String getPackDt() {
		return packDt;
	}
	/**
	 * @param packDt the packDt to set
	 */
	public void setPackDt(String packDt) {
		this.packDt = packDt;
	}
	/**
	 * @return the pItemMnftNo
	 */
	public String getpItemMnftNo() {
		return pItemMnftNo;
	}
	/**
	 * @param pItemMnftNo the pItemMnftNo to set
	 */
	public void setpItemMnftNo(String pItemMnftNo) {
		this.pItemMnftNo = pItemMnftNo;
	}
	/**
	 * @return the sampleRm
	 */
	public String getSampleRm() {
		return sampleRm;
	}
	/**
	 * @param sampleRm the sampleRm to set
	 */
	public void setSampleRm(String sampleRm) {
		this.sampleRm = sampleRm;
	}

	/**
	 * @return the vrtlReqIdx
	 */
	public String getVrtlReqIdx() {
		return vrtlReqIdx;
	}
	/**
	 * @param vrtlReqIdx the vrtlReqIdx to set
	 */
	public void setVrtlReqIdx(String vrtlReqIdx) {
		this.vrtlReqIdx = vrtlReqIdx;
	}
	/**
	 * @return the reqTitle
	 */
	public String getReqTitle() {
		return reqTitle;
	}
	/**
	 * @param reqTitle the reqTitle to set
	 */
	public void setReqTitle(String reqTitle) {
		this.reqTitle = reqTitle;
	}
	/**
	 * @return the addGridData
	 */
	public List<Ra02VO> getAddGridData() {
		return addGridData;
	}
	/**
	 * @param addGridData the addGridData to set
	 */
	public void setAddGridData(List<Ra02VO> addGridData) {
		this.addGridData = addGridData;
	}
	/**
	 * @return the vrtlReqSampleSeq
	 */
	public String getVrtlReqSampleSeq() {
		return vrtlReqSampleSeq;
	}
	/**
	 * @param vrtlReqSampleSeq the vrtlReqSampleSeq to set
	 */
	public void setVrtlReqSampleSeq(String vrtlReqSampleSeq) {
		this.vrtlReqSampleSeq = vrtlReqSampleSeq;
	}
	/**
	 * @return the sampleNm
	 */
	public String getSampleNm() {
		return sampleNm;
	}
	/**
	 * @param sampleNm the sampleNm to set
	 */
	public void setSampleNm(String sampleNm) {
		this.sampleNm = sampleNm;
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
	 * @return the vrtlState
	 */
	public String getVrtlState() {
		return vrtlState;
	}
	/**
	 * @param vrtlState the vrtlState to set
	 */
	public void setVrtlState(String vrtlState) {
		this.vrtlState = vrtlState;
	}
	/**
	 * @return the reqUserId
	 */
	public String getReqUserId() {
		return reqUserId;
	}
	/**
	 * @param reqUserId the reqUserId to set
	 */
	public void setReqUserId(String reqUserId) {
		this.reqUserId = reqUserId;
	}
	/**
	 * @return the reqDeptCd
	 */
	public String getReqDeptCd() {
		return reqDeptCd;
	}
	/**
	 * @param reqDeptCd the reqDeptCd to set
	 */
	public void setReqDeptCd(String reqDeptCd) {
		this.reqDeptCd = reqDeptCd;
	}
	/**
	 * @return the prdlstCd
	 */
	public String getPrdlstCd() {
		return prdlstCd;
	}
	/**
	 * @param prdlstCd the prdlstCd to set
	 */
	public void setPrdlstCd(String prdlstCd) {
		this.prdlstCd = prdlstCd;
	}
	/**
	 * @return the shlifeDt
	 */
	public String getShlifeDt() {
		return shlifeDt;
	}
	/**
	 * @param shlifeDt the shlifeDt to set
	 */
	public void setShlifeDt(String shlifeDt) {
		this.shlifeDt = shlifeDt;
	}
	/**
	 * @return the entpRegNo
	 */
	public String getEntpRegNo() {
		return entpRegNo;
	}
	/**
	 * @param entpRegNo the entpRegNo to set
	 */
	public void setEntpRegNo(String entpRegNo) {
		this.entpRegNo = entpRegNo;
	}
	/**
	 * @return the updateGridData
	 */
	public List<Ra02VO> getUpdateGridData() {
		return updateGridData;
	}
	/**
	 * @param updateGridData the updateGridData to set
	 */
	public void setUpdateGridData(List<Ra02VO> updateGridData) {
		this.updateGridData = updateGridData;
	}
	/**
	 * @return the delGridData
	 */
	public List<Ra02VO> getDelGridData() {
		return delGridData;
	}
	/**
	 * @param delGridData the delGridData to set
	 */
	public void setDelGridData(List<Ra02VO> delGridData) {
		this.delGridData = delGridData;
	}
	/**
	 * @return the addGridDataInsert
	 */
	public List<Ra02VO> getAddGridDataInsert() {
		return addGridDataInsert;
	}
	/**
	 * @param addGridDataInsert the addGridDataInsert to set
	 */
	public void setAddGridDataInsert(List<Ra02VO> addGridDataInsert) {
		this.addGridDataInsert = addGridDataInsert;
	}
	/**
	 * @return the smpNo
	 */
	public String getSmpNo() {
		return smpNo;
	}
	/**
	 * @param smpNo the smpNo to set
	 */
	public void setSmpNo(String smpNo) {
		this.smpNo = smpNo;
	}



}