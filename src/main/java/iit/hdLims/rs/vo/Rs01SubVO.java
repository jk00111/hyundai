package iit.hdLims.rs.vo;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;

@JsonIgnoreProperties(ignoreUnknown=true)
public class Rs01SubVO {

	private String stdCd, pcouCd, strinUseDt, workCd;
	private String pasgCd;

	/**
	 * @return the pasgCd
	 */
	public String getPasgCd() {
		return pasgCd;
	}

	/**
	 * @param pasgCd the pasgCd to set
	 */
	public void setPasgCd(String pasgCd) {
		this.pasgCd = pasgCd;
	}

	/**
	 * @return the workCd
	 */
	public String getWorkCd() {
		return workCd;
	}

	/**
	 * @param workCd the workCd to set
	 */
	public void setWorkCd(String workCd) {
		this.workCd = workCd;
	}

	/**
	 * @return the stdCd
	 */
	public String getStdCd() {
		return stdCd;
	}

	/**
	 * @param stdCd the stdCd to set
	 */
	public void setStdCd(String stdCd) {
		this.stdCd = stdCd;
	}

	/**
	 * @return the pcouCd
	 */
	public String getPcouCd() {
		return pcouCd;
	}

	/**
	 * @param pcouCd the pcouCd to set
	 */
	public void setPcouCd(String pcouCd) {
		this.pcouCd = pcouCd;
	}

	/**
	 * @return the strinUseDt
	 */
	public String getStrinUseDt() {
		return strinUseDt;
	}

	/**
	 * @param strinUseDt the strinUseDt to set
	 */
	public void setStrinUseDt(String strinUseDt) {
		this.strinUseDt = strinUseDt;
	}

}
