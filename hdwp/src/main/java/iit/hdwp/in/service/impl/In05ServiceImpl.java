package iit.hdwp.in.service.impl;

import iit.hdwp.cm.dao.Cm07DAO;
import iit.hdwp.in.dao.In05DAO;
import iit.hdwp.in.service.In05Service;
import iit.hdwp.in.vo.In05VO;
import iit.hdwp.util.CommonUtil;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class In05ServiceImpl extends EgovAbstractServiceImpl implements In05Service {

	 	@Autowired
	    private In05DAO In05dao;
	 	@Autowired
		private Cm07DAO cm07DAO;

		@Override
		public List<In05VO> selectImpisList(EgovMap map) {
			return In05dao.selectImpisList(map);
		}

		@Override
		public int impisSave(EgovMap map) throws Exception {
			int value = 0;
			//alert Id 저장
			map.put("alertId", cm07DAO.alertInfoSave(map));

			try{
				In05dao.impisSave(map);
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
				In05dao.impisSaveTemp(map);
				value = 1;
			}catch(Exception e){
				value = 2;
			}
			return value;
		}

		@Override
		public In05VO selectImpis(EgovMap egovMap) throws Exception {
			return In05dao.selectImpis(egovMap);
		}
		@Override
		public int impisDelete(EgovMap map) throws Exception {
			//알림
			cm07DAO.alertInfoAllDelete(map);
			return In05dao.impisDelete(map);
		}

}
