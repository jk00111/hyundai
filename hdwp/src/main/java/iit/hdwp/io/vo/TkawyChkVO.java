package iit.hdwp.io.vo;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;

@JsonIgnoreProperties(ignoreUnknown=true)
public class TkawyChkVO {

	private Integer   tkawyIdx     ; /* 대외기관IDX              NUMBER(22)     */
    private String chckBoxSe       ; /* IO체크박스구분_P09       VARCHAR2(6)    */
    private String comCode         ; /* 공통코드_P10_P11_P12     VARCHAR2(6)    */
    private String etcNm           ; /* 기타명                   VARCHAR2(100)  */

	/**
	 * @return the tkawyIdx
	 */
	public Integer getTkawyIdx() {
		return tkawyIdx;
	}
	/**
	 * @param tkawyIdx the tkawyIdx to set
	 */
	public void setTkawyIdx(Integer tkawyIdx) {
		this.tkawyIdx = tkawyIdx;
	}
	/**
	 * @return the chckBoxSe
	 */
	public String getChckBoxSe() {
		return chckBoxSe;
	}
	/**
	 * @param chckBoxSe the chckBoxSe to set
	 */
	public void setChckBoxSe(String chckBoxSe) {
		this.chckBoxSe = chckBoxSe;
	}
	/**
	 * @return the comCode
	 */
	public String getComCode() {
		return comCode;
	}
	/**
	 * @param comCode the comCode to set
	 */
	public void setComCode(String comCode) {
		this.comCode = comCode;
	}
	/**
	 * @return the etcNm
	 */
	public String getEtcNm() {
		return etcNm;
	}
	/**
	 * @param etcNm the etcNm to set
	 */
	public void setEtcNm(String etcNm) {
		this.etcNm = etcNm;
	}

}
