package iit.hdwp.ra.service;

import iit.hdwp.ra.vo.Ra05VO;

import java.util.List;

import egovframework.rte.psl.dataaccess.util.EgovMap;


public interface Ra05Service {

	public List<Ra05VO> totalSelect(EgovMap egovMap) throws Exception;
}
