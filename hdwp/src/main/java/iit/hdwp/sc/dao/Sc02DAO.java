package iit.hdwp.sc.dao;

import iit.hdwp.sc.vo.Sc02VO;
import iit.hdwp.util.CommonUtil;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Sc02DAO extends EgovAbstractMapper {
	public List<Sc02VO> selectScDiatyChckList(EgovMap map) throws Exception {
		return selectList("sc02.selectScDiatyChckList", map);
	}

	public List<Sc02VO> selectSc0201IDiaryChckIemList(EgovMap map) throws Exception {
		return selectList("sc02.selectSc0201IDiaryChckIemList", map);
	}

	public int insertSc0201I(EgovMap map) throws Exception {
		return insert("sc02.insertSc0201I", map);
	}

	public int updateSc0201I(EgovMap map) throws Exception {
		return update("sc02.updateSc0201I", map);
	}

	public int sc0201ICheckSave(EgovMap map) throws Exception {
		return selectOne("sc02.sc0201ICheckSave", map);
	}

	public int scDiaryChckDelete(EgovMap map) throws Exception {
		return delete("sc02.scDiaryChckDelete", map);
	}

	public int sc0201MSave(EgovMap map) throws Exception {
		return insert("sc02.sc0201MSave", map);
	}
	public Sc02VO selectScDiatyAppr(EgovMap map)  throws Exception {
		return (Sc02VO) CommonUtil.mapToObject(selectOne("sc02.selectScDiatyAppr", map),Sc02VO.class);
	}

	public int updateSc0201Mmanagt(EgovMap map) throws Exception {
		return update("sc02.updateSc0201Mmanagt", map);
	}

	public int fileSave(EgovMap map) throws Exception {
		return update("sc02.fileSave", map);
	}
}
