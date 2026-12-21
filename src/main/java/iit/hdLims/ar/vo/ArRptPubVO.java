package iit.hdLims.ar.vo;

import iit.hdLims.util.JacksonView;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;
import com.fasterxml.jackson.annotation.JsonView;

@JsonIgnoreProperties(ignoreUnknown=true)
public class ArRptPubVO {
	@JsonView(JacksonView.Pulbic.class)
	private String reqNo; /*의뢰번호*/
	private Integer pubIdx; /*발행인덱스*/
	private String pubId; /*발행자ID*/
	private String pubDt; /*발행일자*/
	private String pubRea; /*발행사유*/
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
	 * @return the pubIdx
	 */
	public Integer getPubIdx() {
		return pubIdx;
	}
	/**
	 * @param pubIdx the pubIdx to set
	 */
	public void setPubIdx(Integer pubIdx) {
		this.pubIdx = pubIdx;
	}
	/**
	 * @return the pubId
	 */
	public String getPubId() {
		return pubId;
	}
	/**
	 * @param pubId the pubId to set
	 */
	public void setPubId(String pubId) {
		this.pubId = pubId;
	}
	/**
	 * @return the pubDt
	 */
	public String getPubDt() {
		return pubDt;
	}
	/**
	 * @param pubDt the pubDt to set
	 */
	public void setPubDt(String pubDt) {
		this.pubDt = pubDt;
	}
	/**
	 * @return the pubRea
	 */
	public String getPubRea() {
		return pubRea;
	}
	/**
	 * @param pubRea the pubRea to set
	 */
	public void setPubRea(String pubRea) {
		this.pubRea = pubRea;
	}




}
