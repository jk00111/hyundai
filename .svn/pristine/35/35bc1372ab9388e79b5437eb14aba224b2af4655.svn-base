package iit.hdLims.ar.vo;

import iit.hdLims.util.JacksonView;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import com.fasterxml.jackson.annotation.JsonView;

/*
 * 반복실험결과
 * */
@JsonIgnoreProperties(ignoreUnknown=true)
public class ArItmReptitVO {
	@JsonView(JacksonView.Pulbic.class)
	private String reqNo           ; /* 의뢰번호                 VARCHAR2(9)    */
	@JsonView(JacksonView.Pulbic.class)
	private String smpNo           ; /* 시료번호                 VARCHAR2(13)   */
	@JsonView(JacksonView.Pulbic.class)
	private Integer   itmSeq       ; /* 시험항목순번             NUMBER(22)     */
	@JsonView(JacksonView.Pulbic.class)
	private Integer   reptitCnt    ; /* 반복카운트               NUMBER(22)     */

    private String   rstVal       ; /* 결과값                   CHAR(18)       */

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
	 * @return the itmSeq
	 */
	public Integer getItmSeq() {
		return itmSeq;
	}
	/**
	 * @param itmSeq the itmSeq to set
	 */
	public void setItmSeq(Integer itmSeq) {
		this.itmSeq = itmSeq;
	}
	/**
	 * @return the reptitCnt
	 */
	public Integer getReptitCnt() {
		return reptitCnt;
	}
	/**
	 * @param reptitCnt the reptitCnt to set
	 */
	public void setReptitCnt(Integer reptitCnt) {
		this.reptitCnt = reptitCnt;
	}
	/**
	 * @return the rstVal
	 */
	public String getRstVal() {
		return rstVal;
	}
	/**
	 * @param rstVal the rstVal to set
	 */
	public void setRstVal(String rstVal) {
		this.rstVal = rstVal;
	}

}
