package iit.hdwp.ra.vo;

import iit.hdwp.cm.vo.CommonVO;


/* =========================================================
 *   Table Name    :
 *   Description   :
 *   Creation Date :
 *   VO Gen Sql    :
 * ========================================================= */
public class Ra04VO extends CommonVO {

	private String reqNo   ;
	private String reReqIdx        ; /* 재검의뢰번호             VARCHAR2(7)    */
	private String reqTitle   ;
	private String reqDt   ;
	private String reqUserId   ;
	private String entpNm   ;
	private String reqObjSe;
	private String reqSe1;
	private String reqSe2;
	private String reqSe3;
	private String reqDtStr;
	private String reqDtEnd;
	private String reqDeptNm;
	private String reqState;
	private String sampleInfoSe    ; /* 시료정보구분L05          VARCHAR2(6)    */
	private String reqJdg       ; /* 의뢰판정L11              CHAR(18)       */
	private String reqJdgNm;
	private Integer notJdgSmpCnt;
	private Integer smpTot;
	private String brofc;
	private String reqBrofcNm;
	
	
	/**
	 * @return the reqBrofcNm
	 */
	public String getReqBrofcNm() {
		return reqBrofcNm;
	}
	/**
	 * @param reqBrofcNm the reqBrofcNm to set
	 */
	public void setReqBrofcNm(String reqBrofcNm) {
		this.reqBrofcNm = reqBrofcNm;
	}
	/**
	 * @return the brofc
	 */
	public String getBrofc() {
		return brofc;
	}
	/**
	 * @param brofc the brofc to set
	 */
	public void setBrofc(String brofc) {
		this.brofc = brofc;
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
	 * @return the reReqIdx
	 */
	public String getReReqIdx() {
		return reReqIdx;
	}
	/**
	 * @param reReqIdx the reReqIdx to set
	 */
	public void setReReqIdx(String reReqIdx) {
		this.reReqIdx = reReqIdx;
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
	 * @return the notJdgSmpCnt
	 */
	public Integer getNotJdgSmpCnt() {
		return notJdgSmpCnt;
	}
	/**
	 * @param notJdgSmpCnt the notJdgSmpCnt to set
	 */
	public void setNotJdgSmpCnt(Integer notJdgSmpCnt) {
		this.notJdgSmpCnt = notJdgSmpCnt;
	}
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
	 * @return the sampleInfoSe
	 */
	public String getSampleInfoSe() {
		return sampleInfoSe;
	}
	/**
	 * @param sampleInfoSe the sampleInfoSe to set
	 */
	public void setSampleInfoSe(String sampleInfoSe) {
		this.sampleInfoSe = sampleInfoSe;
	}
	/**
	 * @return the smpTot
	 */
	public Integer getSmpTot() {
		return smpTot;
	}
	/**
	 * @param smpTot the smpTot to set
	 */
	public void setSmpTot(Integer smpTot) {
		this.smpTot = smpTot;
	}

}