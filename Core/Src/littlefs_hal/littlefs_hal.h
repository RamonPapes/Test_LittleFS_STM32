/*
 * flash.h
 *
 *  Created on: Oct 3, 2025
 *      Author: ramon.papes
 */

#ifndef SRC_LITTLEFS_HAL_LITTLEFS_HAL_H_
#define SRC_LITTLEFS_HAL_LITTLEFS_HAL_H_

#include "../littlefs/lfs.h"
#include "stm32h7xx_hal.h"

// Número de setores reservados (32 * 512 bytes = 16 KB)
#define LFS_SECTOR_COUNT 32

// TAMANHO DO SETOR NA SRAM 512
#define LFS_SECTOR_SIZE 128



// READ
int mem_read(const struct lfs_config *c, lfs_block_t block, lfs_off_t off, void *buffer, lfs_size_t size);

//WRITE
int mem_write(const struct lfs_config *c, lfs_block_t block, lfs_off_t off, const void *buffer, lfs_size_t size);

//ERASE
int mem_erase(const struct lfs_config *c, lfs_block_t block);

//SYNC
int mem_sync(const struct lfs_config *c);


#endif /* SRC_LITTLEFS_HAL_LITTLEFS_HAL_H_ */
