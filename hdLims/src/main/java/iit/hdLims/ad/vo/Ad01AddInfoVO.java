package iit.hdLims.ad.vo;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;

@JsonIgnoreProperties(ignoreUnknown=true)
public class Ad01AddInfoVO {
	private String reqNo, addSeq, addDiv ,rmk;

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
	 * @return the addSeq
	 */
	public String getAddSeq() {
		return addSeq;
	}

	/**
	 * @param addSeq the addSeq to set
	 */
	public void setAddSeq(String addSeq) {
		this.addSeq = addSeq;
	}

	/**
	 * @return the addDiv
	 */
	public String getAddDiv() {
		return addDiv;
	}

	/**
	 * @param addDiv the addDiv to set
	 */
	public void setAddDiv(String addDiv) {
		this.addDiv = addDiv;
	}

	/**
	 * @return the rmk
	 */
	public String getRmk() {
		return rmk;
	}

	/**
	 * @param rmk the rmk to set
	 */
	public void setRmk(String rmk) {
		this.rmk = rmk;
	}

}
