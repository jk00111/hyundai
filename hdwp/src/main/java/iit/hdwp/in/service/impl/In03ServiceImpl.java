package iit.hdwp.in.service.impl;

import java.util.List;

import iit.hdwp.in.dao.In03DAO;
import iit.hdwp.in.service.In03Service;
import iit.hdwp.in.vo.In03VO;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class In03ServiceImpl extends EgovAbstractServiceImpl implements In03Service {

	@Autowired
    private In03DAO In03dao;

 	@Override
	public List<In03VO> selectLawordDtaList(EgovMap map) {
		return In03dao.selectLawordDtaList(map);
	}


	@Override
	public int lawordDtaSave(EgovMap map) {
		int saveType = 0;
		try{
			In03dao.lawordDtaSave(map);
			saveType = 1;
		}catch(Exception e){
			saveType = 2;
		}
		return saveType;
	}

	@Override
	public int lawordDtaDelete(EgovMap map) {
		return In03dao.lawordDtaDelete(map);
	}

	@Override
	public In03VO selectLawordDta(EgovMap egovMap) throws Exception {
		return In03dao.selectLawordDta(egovMap);
	}
}
