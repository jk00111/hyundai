package iit.hdLims.rs.vo;

import com.fasterxml.jackson.annotation.JsonIgnoreProperties;

@JsonIgnoreProperties(ignoreUnknown=true)
public class Rs10SubVO {
	private String rfsdGrup1Cd, rfsdGrup1Nm;
	private String rfsdGrup2Cd, rfsdGrup2Nm;
	private String useYn;
	/**
	 * @return the rfsdGrup1Cd
	 */
	public String getRfsdGrup1Cd() {
		return rfsdGrup1Cd;
	}
	/**
	 * @param rfsdGrup1Cd the rfsdGrup1Cd to set
	 */
	public void setRfsdGrup1Cd(String rfsdGrup1Cd) {
		this.rfsdGrup1Cd = rfsdGrup1Cd;
	}
	/**
	 * @return the rfsdGrup1Nm
	 */
	public String getRfsdGrup1Nm() {
		return rfsdGrup1Nm;
	}
	/**
	 * @param rfsdGrup1Nm the rfsdGrup1Nm to set
	 */
	public void setRfsdGrup1Nm(String rfsdGrup1Nm) {
		this.rfsdGrup1Nm = rfsdGrup1Nm;
	}
	/**
	 * @return the rfsdGrup2Cd
	 */
	public String getRfsdGrup2Cd() {
		return rfsdGrup2Cd;
	}
	/**
	 * @param rfsdGrup2Cd the rfsdGrup2Cd to set
	 */
	public void setRfsdGrup2Cd(String rfsdGrup2Cd) {
		this.rfsdGrup2Cd = rfsdGrup2Cd;
	}
	/**
	 * @return the rfsdGrup2Nm
	 */
	public String getRfsdGrup2Nm() {
		return rfsdGrup2Nm;
	}
	/**
	 * @param rfsdGrup2Nm the rfsdGrup2Nm to set
	 */
	public void setRfsdGrup2Nm(String rfsdGrup2Nm) {
		this.rfsdGrup2Nm = rfsdGrup2Nm;
	}
	/**
	 * @return the useYn
	 */
	public String getUseYn() {
		return useYn;
	}
	/**
	 * @param useYn the useYn to set
	 */
	public void setUseYn(String useYn) {
		this.useYn = useYn;
	}
}
