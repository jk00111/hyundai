package iit.hdwp.in.service.impl;

import iit.hdwp.cm.dao.Cm07DAO;
import iit.hdwp.cm.dao.Cm11DAO;
import iit.hdwp.in.dao.In08DAO;
import iit.hdwp.in.service.In08Service;
import iit.hdwp.in.vo.In08VO;
import iit.hdwp.util.CommonUtil;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class In08ServiceImpl extends EgovAbstractServiceImpl implements In08Service {
	/*관리지침 메뉴 새로 생성 211124*/
	 @Autowired
	 private In08DAO In08dao;
	 @Autowired
	 private Cm07DAO cm07DAO;
	 @Autowired
	 private Cm11DAO cm11DAO;

		@Override
		public List<In08VO> selectGudlList(EgovMap map) {
			return In08dao.selectGudlList(map);
		}

		@Override
		public int gudlSave(EgovMap map) throws Exception {
			System.out.println(map.get("cm11VO"));
			//alert Id 저장
			map.put("alertId", cm07DAO.alertInfoSave(map));
			//결재 라인 저장
			map.put("apprId",cm11DAO.apprLineDtlSave(map));
			//관리지침 등록
			int value = 0;
			try{
				In08dao.gudlSave(map);
				value = 1;
			}catch(Exception e){
				value = 2;
			}

			return value;
		}

		@Override
		public In08VO selectGudl (EgovMap egovMap) throws Exception {
			return In08dao.selectGudl(egovMap);
		}

		@Override
		public int gudlDelete(EgovMap map) throws Exception {
			//알림
			cm07DAO.alertInfoAllDelete(map);
			//결재
			cm11DAO.apprLineDtlAllDelete(map);
			return In08dao.gudlDelete(map);
		}

}
