package iit.hdwp.cp.service;

import iit.hdwp.cp.vo.ComplainVO;

import java.util.List;

import egovframework.rte.psl.dataaccess.util.EgovMap;


public interface Cp01Service {


	public ComplainVO selectComplain(EgovMap egovMap) throws Exception;

	public List<ComplainVO> selectListComplain(EgovMap egovMap) throws Exception;

	public List<ComplainVO> complainCount(EgovMap egovMap) throws Exception;

	public ComplainVO saveComplain(EgovMap egovMap) throws Exception;

	public int deleteComplain(EgovMap egovMap) throws Exception;

}
