package iit.hdwp.in.service.impl;

import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;

import iit.hdwp.cm.dao.Cm02DAO;
import iit.hdwp.cm.dao.Cm07DAO;
import iit.hdwp.cm.dao.Cm11DAO;
import iit.hdwp.in.dao.In04DAO;
import iit.hdwp.in.service.In04Service;
import iit.hdwp.in.vo.In04VO;
import iit.hdwp.util.CommonUtil;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Service
public class In04ServiceImpl extends EgovAbstractServiceImpl implements In04Service {

	@Autowired
	private In04DAO In04dao;

	@Autowired
	private Cm02DAO cm02DAO;

	@Autowired
	private Cm07DAO cm07DAO;

	@Autowired
	private Cm11DAO cm11DAO;

	@Override
	public List<In04VO> selectEdcList(EgovMap map) throws Exception {
		List<EgovMap> edcList = In04dao.selectEdcList(map);
		List<In04VO> list = new ArrayList<In04VO>();
		EgovMap map2 = new EgovMap();
		for(EgovMap egvMap : edcList){
			In04VO vo = (In04VO) CommonUtil.mapToObject(egvMap, In04VO.class);
			if(vo.getFileId() != null){
				map2.put("fileId", vo.getFileId());
				vo.setFileList(cm02DAO.selectFileList(map2));
			}
			list.add(vo);
		}
		return list;
	}

		@Override
		public int edcSave(EgovMap map) throws Exception {
			//alert Id 저장
			map.put("alertId", cm07DAO.alertInfoSave(map));
			//결재 라인 저장
			map.put("apprId", cm11DAO.apprLineDtlSave(map));
			return In04dao.edcSave(map);
		}

		@Override
		public In04VO selectEdc(EgovMap egovMap) throws Exception {
			In04VO in04VO = (In04VO) CommonUtil.mapToObject(In04dao.selectEdc(egovMap), In04VO.class);
			return in04VO;
		}

		@Override
		public In04VO selectEdcDtl (EgovMap egovMap) throws Exception {
			return In04dao.selectEdcDtl(egovMap);
		}

		@Override
		public int edcDelete(EgovMap map) throws Exception{
			//알림
			cm07DAO.alertInfoAllDelete(map);
			//결재
			cm11DAO.apprLineDtlAllDelete(map);
			return In04dao.edcDelete(map);
		}
		
		@Override
		public int edcOpenYnReSave(EgovMap map) {
			return In04dao.edcOpenYnReSave(map);
		}
}
