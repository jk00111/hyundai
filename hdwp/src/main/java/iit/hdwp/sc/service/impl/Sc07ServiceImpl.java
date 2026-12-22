package iit.hdwp.sc.service.impl;

import java.util.List;

import iit.hdwp.sc.dao.Sc07DAO;
import iit.hdwp.sc.service.Sc07Service;
import iit.hdwp.sc.vo.Sc07VO;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;


@Service
public class Sc07ServiceImpl extends EgovAbstractServiceImpl implements Sc07Service {

	@Autowired
	private Sc07DAO sc07DAO;

	@Override
	public List<Sc07VO> scAtrCount(EgovMap egovMap)
			throws Exception {
		return sc07DAO.scAtrCount(egovMap);
	}



}
