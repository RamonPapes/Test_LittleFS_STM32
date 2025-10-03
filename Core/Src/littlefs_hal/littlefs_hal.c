/*
 * flash.c
 *
 *  Created on: Oct 3, 2025
 *      Author: ramon.papes
 */

#include "littlefs_hal.h"

uint8_t lfs_sram_storage[LFS_SECTOR_COUNT * LFS_SECTOR_SIZE];

int mem_read(const struct lfs_config *c, lfs_block_t block,
		lfs_off_t off, void *buffer, lfs_size_t size) {
	size_t offset_total = (size_t) (block * c->block_size) + off;
	memcpy(buffer, lfs_sram_storage + offset_total, size);

	return LFS_ERR_OK;
}

int mem_write(const struct lfs_config *c, lfs_block_t block,
		lfs_off_t off, const void *buffer, lfs_size_t size) {
	size_t offset_total = (size_t) (block * c->block_size) + off;
	memcpy(lfs_sram_storage + offset_total, buffer, size);

	return LFS_ERR_OK;
}

int mem_erase(const struct lfs_config *c, lfs_block_t block) {
    size_t offset_start = (size_t)(block * c->block_size);
    memset(lfs_sram_storage + offset_start, 0xFF, c->block_size);
    return LFS_ERR_OK;
}

int mem_sync(const struct lfs_config *c) {
	return LFS_ERR_OK;
}

