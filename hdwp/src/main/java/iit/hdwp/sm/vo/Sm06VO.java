package iit.hdwp.sm.vo;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;

@JsonIgnoreProperties(ignoreUnknown=true)
public class Sm06VO {
	private String useId, useNm, useIp, useDate, useMenuNm, etc;
	private String useLogIdx, searchDate1, searchDate2;
	/**
	 * @return the searchDate1
	 */
	public String getSearchDate1() {
		return searchDate1;
	}
	/**
	 * @param searchDate1 the searchDate1 to set
	 */
	public void setSearchDate1(String searchDate1) {
		this.searchDate1 = searchDate1;
	}
	/**
	 * @return the searchDate2
	 */
	public String getSearchDate2() {
		return searchDate2;
	}
	/**
	 * @param searchDate2 the searchDate2 to set
	 */
	public void setSearchDate2(String searchDate2) {
		this.searchDate2 = searchDate2;
	}
	/**
	 * @return the useId
	 */
	public String getUseId() {
		return useId;
	}
	/**
	 * @param useId the useId to set
	 */
	public void setUseId(String useId) {
		this.useId = useId;
	}
	/**
	 * @return the useNm
	 */
	public String getUseNm() {
		return useNm;
	}
	/**
	 * @param useNm the useNm to set
	 */
	public void setUseNm(String useNm) {
		this.useNm = useNm;
	}
	/**
	 * @return the useIp
	 */
	public String getUseIp() {
		return useIp;
	}
	/**
	 * @param useIp the useIp to set
	 */
	public void setUseIp(String useIp) {
		this.useIp = useIp;
	}
	/**
	 * @return the useDate
	 */
	public String getUseDate() {
		return useDate;
	}
	/**
	 * @param useDate the useDate to set
	 */
	public void setUseDate(String useDate) {
		this.useDate = useDate;
	}
	/**
	 * @return the useMenuNm
	 */
	public String getUseMenuNm() {
		return useMenuNm;
	}
	/**
	 * @param useMenuNm the useMenuNm to set
	 */
	public void setUseMenuNm(String useMenuNm) {
		this.useMenuNm = useMenuNm;
	}
	/**
	 * @return the etc
	 */
	public String getEtc() {
		return etc;
	}
	/**
	 * @param etc the etc to set
	 */
	public void setEtc(String etc) {
		this.etc = etc;
	}
	/**
	 * @return the useLogIdx
	 */
	public String getUseLogIdx() {
		return useLogIdx;
	}
	/**
	 * @param useLogIdx the useLogIdx to set
	 */
	public void setUseLogIdx(String useLogIdx) {
		this.useLogIdx = useLogIdx;
	}
}
