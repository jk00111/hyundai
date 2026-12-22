package iit.hdwp.in.service.impl;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;
import iit.hdwp.cm.dao.Cm07DAO;
import iit.hdwp.in.dao.In07DAO;
import iit.hdwp.in.service.In07Service;
import iit.hdwp.in.vo.In07VO;

@Service
public class In07ServiceImpl extends EgovAbstractServiceImpl implements In07Service {

	@Autowired
    private In07DAO In07dao;
 	@Autowired
	private Cm07DAO cm07DAO;

 	@Override
	public List<In07VO> selectImpisList(EgovMap map) {
		return In07dao.selectImpisList(map);
	}

 	@Override
	public int impisSave(EgovMap map) throws Exception {
		int value = 0;
		//alert Id 저장
		map.put("alertId", cm07DAO.alertInfoSave(map));

		try{
			In07dao.impisSave(map);
			value = 1;
		}catch(Exception e){
			value = 2;
		}
		return value;
	}

 	@Override
	public int impisSaveTemp(EgovMap map) {
		int value = 0;
		//alert Id 저장
//		map.put("alertId", cm07DAO.alertInfoSave(map));
		try{
			In07dao.impisSaveTemp(map);
			value = 1;
		}catch(Exception e){
			value = 2;
		}
		return value;
	}

 	@Override
	public In07VO selectImpis(EgovMap egovMap) throws Exception {
		return In07dao.selectImpis(egovMap);
	}
	@Override
	public int impisDelete(EgovMap map) throws Exception {
		//알림
		cm07DAO.alertInfoAllDelete(map);
		return In07dao.impisDelete(map);
	}

}
