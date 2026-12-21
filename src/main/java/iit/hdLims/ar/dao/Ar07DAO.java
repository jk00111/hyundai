package iit.hdLims.ar.dao;

import iit.hdLims.ar.vo.Ar07VO;

import java.util.List;

import org.apache.commons.lang3.StringUtils;
import org.springframework.stereotype.Repository;

import egovframework.rte.psl.dataaccess.EgovAbstractMapper;
import egovframework.rte.psl.dataaccess.util.EgovMap;

@Repository
public class Ar07DAO extends EgovAbstractMapper {

	public List<Ar07VO> selectEntpPop(EgovMap egovMap) {
		return selectList("ar07.selectEntpPop", egovMap);
	}
	
	public int estSave(EgovMap map) {
		
		//Integer saveType = 0;
	//	if(StringUtils.isEmpty(entpIdx)){
		int value = 0;
		value = insert("ar07.estSave", map);
	//		saveType = 1;
	//	}else{
	//		update("sm07.entpUpdate", map);
	//		saveType = 2;
	//	}
		return (Integer) map.get("estIdx");
	}
	
	public List<Ar07VO> estSelect(EgovMap egovMap) {
		return selectList("ar07.estSelect", egovMap);
	}
	
	public int estItemSave(EgovMap map){
		Integer saveType= 0;
			int insert = insert("ar07.estItemSave", map);
			saveType = 1;
		return saveType;
	}
	
	public int estFeeSave(EgovMap map){
		Integer saveType2= 0;
			int insert = insert("ar07.estFeeSave", map);
			saveType2 = 1;
		return saveType2;
	}
	
	public int arEstDelete(EgovMap map){
		Integer saveType= 0;
			int update = update("ar07.arEstDelete", map);
			saveType = 1;
		return saveType;
	}
//수정	
	public int estModify(EgovMap map){
		Integer saveType= 0;
			int update = update("ar07.estModify", map);
			saveType = 1;
		return saveType;
	}
	
	public int delGridData(EgovMap map){
		Integer saveType2= 0;
			int delete = delete("ar07.delGridData", map);
			saveType2 = 1;
		return saveType2;
	}
	
	public int addGridData(EgovMap map){
		Integer saveType2= 0;
			int insert = insert("ar07.addGridData", map);
			saveType2 = 1;
		return saveType2;
	}
	
	public int updateGridData(EgovMap map){
		Integer saveType2= 0;
			int update = update("ar07.updateGridData", map);
			saveType2 = 1;
		return saveType2;
	}
	
	public int delGridData03(EgovMap map){
		Integer saveType3= 0;
			int delete = delete("ar07.delGridData03", map);
			saveType3 = 1;
		return saveType3;
	}
	
	public int addGridData03(EgovMap map){
		Integer saveType3= 0;
			int insert = insert("ar07.addGridData03", map);
			saveType3 = 1;
		return saveType3;
	}
	
	public int updateGridData03(EgovMap map){
		Integer saveType3= 0;
			int update = update("ar07.updateGridData03", map);
			saveType3 = 1;
		return saveType3;
	}
//	
	public List<Ar07VO> selectestItem(EgovMap egovMap) {
		return selectList("ar07.selectestItem", egovMap);
	}
	
	public List<Ar07VO> selectestFee(EgovMap egovMap) {
		return selectList("ar07.selectestFee", egovMap);
	}
}
