package iit.hdwp.cm.service.impl;

import java.util.List;

import iit.hdwp.cm.dao.Cm12DAO;
import iit.hdwp.cm.service.Cm12Service;
import iit.hdwp.cm.vo.Cm12VO;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class Cm12ServiceImpl extends EgovAbstractServiceImpl implements Cm12Service{

	private static final Logger LOGGER = LoggerFactory.getLogger(Cm11ServiceImpl.class);

	@Autowired
	private Cm12DAO cm12DAO;

	@Override
	public List<Cm12VO> selectBrandList(EgovMap map) throws Exception {
		return cm12DAO.selectBrandList(map);
	}

	@Override
	public List<Cm12VO> selectBizplcList(EgovMap map) throws Exception {
		return cm12DAO.selectBizplcList(map);
	}

	@Override
	public List<Cm12VO> selectFgnList(EgovMap map) throws Exception {
		return cm12DAO.selectFgnList(map);
	}

}
