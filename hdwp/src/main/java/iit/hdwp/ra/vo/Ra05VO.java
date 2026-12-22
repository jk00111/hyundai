package iit.hdwp.ra.vo;

import java.util.List;

import iit.hdwp.cm.vo.CommonVO;


/* =========================================================
 *   Table Name    :
 *   Description   :
 *   Creation Date :
 *   VO Gen Sql    :
 * ========================================================= */
public class Ra05VO extends CommonVO {

	private String reqNo   ;
	private String reqTitle   ;
	private String reqDt   ;
	private String reqUserId   ;
	private String entpNm   ;
	private String reqObjSe   ;
	private String reqSe1;
	private String reqSe2;
	private String reqSe3;
	private String reqDtStr;
	private String reqDtEnd;
	private String reqDeptNm;
	private String reqState;
	private String searchType;
	private String userId;
	private String reqJdg, reqJdgNm;
	private String fMkerNm, fEcoYn,fTrtmtCrtfcNo,fMakerCrtfcNo,smpNm,prdlstNm,smpNo;

	/**
	 * @return the reqJdgNm
	 */
	public String getReqJdgNm() {
		return reqJdgNm;
	}
	/**
	 * @param reqJdgNm the reqJdgNm to set
	 */
	public void setReqJdgNm(String reqJdgNm) {
		this.reqJdgNm = reqJdgNm;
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
	 * @return the searchType
	 */
	public String getSearchType() {
		return searchType;
	}
	/**
	 * @param searchType the searchType to set
	 */
	public void setSearchType(String searchType) {
		this.searchType = searchType;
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
	 * @return the reqSe1
	 */
	public String getReqSe1() {
		return reqSe1;
	}
	/**
	 * @param reqSe1 the reqSe1 to set
	 */
	public void setReqSe1(String reqSe1) {
		this.reqSe1 = reqSe1;
	}
	/**
	 * @return the reqSe2
	 */
	public String getReqSe2() {
		return reqSe2;
	}
	/**
	 * @param reqSe2 the reqSe2 to set
	 */
	public void setReqSe2(String reqSe2) {
		this.reqSe2 = reqSe2;
	}
	/**
	 * @return the reqSe3
	 */
	public String getReqSe3() {
		return reqSe3;
	}
	/**
	 * @param reqSe3 the reqSe3 to set
	 */
	public void setReqSe3(String reqSe3) {
		this.reqSe3 = reqSe3;
	}
	/**
	 * @return the reqDtStr
	 */
	public String getReqDtStr() {
		return reqDtStr;
	}
	/**
	 * @param reqDtStr the reqDtStr to set
	 */
	public void setReqDtStr(String reqDtStr) {
		this.reqDtStr = reqDtStr;
	}
	/**
	 * @return the reqDtEnd
	 */
	public String getReqDtEnd() {
		return reqDtEnd;
	}
	/**
	 * @param reqDtEnd the reqDtEnd to set
	 */
	public void setReqDtEnd(String reqDtEnd) {
		this.reqDtEnd = reqDtEnd;
	}
	/**
	 * @return the reqDeptNm
	 */
	public String getReqDeptNm() {
		return reqDeptNm;
	}
	/**
	 * @param reqDeptNm the reqDeptNm to set
	 */
	public void setReqDeptNm(String reqDeptNm) {
		this.reqDeptNm = reqDeptNm;
	}
	/**
	 * @return the reqState
	 */
	public String getReqState() {
		return reqState;
	}
	/**
	 * @param reqState the reqState to set
	 */
	public void setReqState(String reqState) {
		this.reqState = reqState;
	}
	/**
	 * @return the fMkerNm
	 */
	public String getfMkerNm() {
		return fMkerNm;
	}
	/**
	 * @param fMkerNm the fMkerNm to set
	 */
	public void setfMkerNm(String fMkerNm) {
		this.fMkerNm = fMkerNm;
	}
	/**
	 * @return the fEcoYn
	 */
	public String getfEcoYn() {
		return fEcoYn;
	}
	/**
	 * @param fEcoYn the fEcoYn to set
	 */
	public void setfEcoYn(String fEcoYn) {
		this.fEcoYn = fEcoYn;
	}
	/**
	 * @return the fTrtmtCrtfcNo
	 */
	public String getfTrtmtCrtfcNo() {
		return fTrtmtCrtfcNo;
	}
	/**
	 * @param fTrtmtCrtfcNo the fTrtmtCrtfcNo to set
	 */
	public void setfTrtmtCrtfcNo(String fTrtmtCrtfcNo) {
		this.fTrtmtCrtfcNo = fTrtmtCrtfcNo;
	}
	/**
	 * @return the fMakerCrtfcNo
	 */
	public String getfMakerCrtfcNo() {
		return fMakerCrtfcNo;
	}
	/**
	 * @param fMakerCrtfcNo the fMakerCrtfcNo to set
	 */
	public void setfMakerCrtfcNo(String fMakerCrtfcNo) {
		this.fMakerCrtfcNo = fMakerCrtfcNo;
	}
	/**
	 * @return the smpNm
	 */
	public String getSmpNm() {
		return smpNm;
	}
	/**
	 * @param smpNm the smpNm to set
	 */
	public void setSmpNm(String smpNm) {
		this.smpNm = smpNm;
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