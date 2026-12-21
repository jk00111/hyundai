package iit.hdLims.rs.dao;

import iit.hdLims.rs.vo.Rs01VO;
import iit.hdLims.rs.vo.Rs05VO;

import java.util.List;

import org.apache.commons.jexl2.UnifiedJEXL.Exception;
import org.apache.logging.log4j.LogManager;
import org.apache.logging.log4j.Logger;
import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Rs05DAO extends EgovAbstractMapper {
	private static final Logger log = LogManager.getLogger();

	public List<Rs05VO> selectRs0501Plist(EgovMap map) throws Exception {
		return selectList("rs05.selectRs0501Plist", map);
	}

	public int insertRs0501P(EgovMap map) throws Exception {
		return insert("rs05.insertRs0501P", map);
	}
	public int updateRs0501P(EgovMap map) throws Exception {
		return update("rs05.updateRs0501P", map);
	}

	public List<Rs05VO> selectRs0501Mlist(EgovMap map) throws Exception {
		return selectList("rs05.selectRs0501Mlist", map);
	}

	public int insertRs0501M(EgovMap map) throws Exception {
		return insert("rs05.insertRs0501M", map);
	}

	public int updateRs0501M(EgovMap map) throws Exception {
		return update("rs05.updateRs0501M", map);
	}

	public EgovMap selectRsMdumDiar(EgovMap map) throws Exception {
		return selectOne("rs05.selectRsMdumDiar", map);
	}

	public List<Rs05VO> selectRsMdumDiarDtl(EgovMap map) throws Exception {
		return selectList("rs05.selectRsMdumDiarDtl", map);
	}

	public List<Rs01VO> selectRs0503Plist(EgovMap map) throws Exception {
		return selectList("rs05.selectRs0503Plist", map);
	}

	public int insertRsMdumDiar(EgovMap map) throws Exception {
		return insert("rs05.insertRsMdumDiar", map);
	}

	public int updateRsMdumDiar(EgovMap map) throws Exception {
		return update("rs05.updateRsMdumDiar", map);
	}

	public int deleteRsMdumDiarDtl(EgovMap map) throws Exception {
		return delete("rs05.deleteRsMdumDiarDtl", map);
	}

	public int insertRsMdumDiarDtl(EgovMap map) throws Exception {
		return insert("rs05.insertRsMdumDiarDtl", map);
	}

	public int updateRsMdumDiarDtl(EgovMap map) throws Exception {
		return update("rs05.updateRsMdumDiarDtl", map);
	}

	public int updateDiarRsMdumMake(EgovMap map) throws Exception {
		return update("rs05.updateDiarRsMdumMake", map);
	}

	public int cofmRs0502P(EgovMap map) throws Exception {
		return selectOne("rs05.cofmRs0502P", map);
	}

	public int updateCofmRs0502P(EgovMap map) throws Exception {
		return update("rs05.updateCofmRs0502P", map);
	}
}
